package kr.cq.common.quiz;


/** Bounded coarse search followed by full-colour refinement of every candidate. */
final class BaselinePortraitMatcher {
    private static final int W=768, TOP=113, BOTTOM=204, CHANNELS=6;
    private static final int KEEP=6, COARSE_SAMPLES=80;
    private static final long MAX_SEARCH_NS=250_000_000L;
    private static final double[] SCALES={.65,.725,.8,.875,.95,1.0,1.025,1.1,1.175,1.25};

    static final class Result {
        final double[] scores;
        final boolean colorConsistent;
        Result(double[] scores,boolean consistent){this.scores=scores;this.colorConsistent=consistent;}
    }
    private static final class Seed {
        double score,angle,scale;
        int x,y;boolean mirror;
        Seed(double score,int x,int y,double angle,double scale,boolean mirror){
            this.score=score;this.x=x;this.y=y;this.angle=angle;this.scale=scale;this.mirror=mirror;
        }
    }
    private static final class Samples {
        int n,inside,primary;
        double[] x,y;
        boolean[] inner;
        double[][] value,centered,innerCentered;
        double[] energy,innerEnergy;
        boolean[] usable;
        Samples(int[] argb,int[] box){
            int width=box[2]-box[0]+1,height=(int)((box[3]-box[1]+1)*.58);
            int capacity=width*height;
            x=new double[capacity];y=new double[capacity];inner=new boolean[capacity];
            value=new double[CHANNELS][capacity];
            for(int yy=0;yy<height;yy+=2)for(int xx=0;xx<width;xx+=2){
                double dx=xx-(width-1)/2.0,dy=yy-(height-1)/2.0;
                if(dx*dx/(width*width*.52*.52)+dy*dy/(height*height*.56*.56)>1)continue;
                x[n]=dx;y[n]=dy;
                inner[n]=dx*dx/(width*width*.36*.36)+dy*dy/(height*height*.44*.44)<=1;
                if(inner[n])inside++;
                int color=argb[(box[1]+yy)*W+box[0]+xx];
                value[0][n]=Frame.gray(color);value[1][n]=(color>>>16)&255;
                value[2][n]=(color>>>8)&255;value[3][n]=color&255;
                value[4][n]=value[2][n]-value[1][n];
                value[5][n]=value[3][n]-value[2][n];n++;
            }
            prepare();
        }
        private Samples(Samples full){
            n=Math.min(COARSE_SAMPLES,full.n);
            x=new double[n];y=new double[n];inner=new boolean[n];value=new double[CHANNELS][n];
            for(int i=0;i<n;i++){
                int source=i*full.n/n;
                x[i]=full.x[source];y[i]=full.y[source];inner[i]=full.inner[source];
                if(inner[i])inside++;
                for(int c=0;c<CHANNELS;c++)value[c][i]=full.value[c][source];
            }
            prepare();
            // Evaluate the same channel across transforms and search stages.
            if(usable[full.primary])primary=full.primary;
        }
        private void prepare(){
            centered=new double[CHANNELS][n];innerCentered=new double[CHANNELS][n];
            energy=new double[CHANNELS];innerEnergy=new double[CHANNELS];usable=new boolean[CHANNELS];
            primary=-1;
            for(int c=0;c<CHANNELS;c++){
                double sum=0,sumInner=0;
                for(int i=0;i<n;i++){sum+=value[c][i];if(inner[i])sumInner+=value[c][i];}
                double mean=n==0?0:sum/n,innerMean=inside==0?0:sumInner/inside;
                for(int i=0;i<n;i++){
                    double v=value[c][i]-mean;centered[c][i]=v;energy[c]+=v*v;
                    if(inner[i]){v=value[c][i]-innerMean;innerCentered[c][i]=v;innerEnergy[c]+=v*v;}
                }
                usable[c]=n>=30&&inside>=15&&energy[c]>=n*25&&innerEnergy[c]>=inside*25;
                if(c<4&&usable[c]&&(primary<0||energy[c]>energy[primary]))primary=c;
            }
            // Luminance is stable across red-flat portraits; use a colour channel if needed.
            if(usable[0])primary=0;
        }
    }
    private static final class Transform {
        final int[] offsets;
        int minX,maxX,minY,maxY;
        Transform(Samples s,double angle,double scale,boolean mirror){
            offsets=new int[s.n];double radians=Math.toRadians(angle);
            double c=Math.cos(radians)*scale,sn=Math.sin(radians)*scale;
            for(int i=0;i<s.n;i++){
                double dx=mirror?-s.x[i]:s.x[i];
                int x=(int)Math.round(c*dx-sn*s.y[i]),y=(int)Math.round(sn*dx+c*s.y[i]);
                offsets[i]=y*W+x;minX=Math.min(minX,x);maxX=Math.max(maxX,x);
                minY=Math.min(minY,y);maxY=Math.max(maxY,y);
            }
        }
    }

    static Result match(int[] argb,int[] box,double[] centers){
        return match(argb,box,centers,MAX_SEARCH_NS);
    }

    static Result match(int[] argb,int[] box,double[] centers,long requestedBudgetNs){
        double[] best={-1,-1,-1,-1};
        if(requestedBudgetNs<=0)return new Result(best,false);
        long deadline=System.nanoTime()+Math.min(MAX_SEARCH_NS,requestedBudgetNs);
        if(argb==null||argb.length!=768*432||box==null||box.length!=4||centers==null||centers.length!=4)
            return new Result(best,false);
        if(box[0]<0||box[1]<0||box[2]>=768||box[3]>=432||box[0]>=box[2]||box[1]>=box[3])
            return new Result(best,false);
        int[] original=argb;
        argb=highpass(argb,10);
        if(false)return new Result(new double[]{-1,-1,-1,-1},false);
        Samples rawFull=new Samples(original,box);
        Samples full=new Samples(argb,box);
        if(full.primary<0)return new Result(best,false);
        Samples coarse=new Samples(full);
        if(coarse.primary<0)return new Result(best,false);
        // Convert the upper comparison band once, instead of extracting channels millions of times.
        int[][] pixelsByChannel=channels(argb);
        int[][] rawPixelsByChannel=channels(original);
        double[] edges=new double[5];
        edges[0]=centers[0]-(centers[1]-centers[0])*.65;
        edges[4]=centers[3]+(centers[3]-centers[2])*.65;
        for(int i=1;i<4;i++)edges[i]=(centers[i-1]+centers[i])/2;
        Seed[][] seeds=new Seed[4][KEEP];
        for(int flip=0;flip<2;flip++)for(int angle=-45;angle<=45;angle+=15)for(double scale:SCALES){
            if(false)return new Result(new double[]{-1,-1,-1,-1},false);
            Transform t=new Transform(coarse,angle,scale,flip!=0);
            for(int candidate=0;candidate<4;candidate++){
                int left=Math.max(101-t.minX,(int)edges[candidate]);
                int right=Math.min(659-t.maxX,(int)edges[candidate+1]);
                int top=Math.max(TOP-t.minY,141),bottom=Math.min(BOTTOM-1-t.maxY,179);
                double peak=-1;int peakX=left,peakY=top;
                for(int y=top;y<=bottom;y+=2)for(int x=left;x<=right;x+=2){
                    double score=correlation(pixelsByChannel[coarse.primary],coarse,t,x+(y-TOP)*W,coarse.primary);
                    if(score>peak){peak=score;peakX=x;peakY=y;}
                }
                if(peak>0){
                    double chroma=0,weights=0;
                    for(int c=4;c<CHANNELS;c++)if(coarse.usable[c]){
                        chroma+=correlation(pixelsByChannel[c],coarse,t,peakX+(peakY-TOP)*W,c);weights++;
                    }
                    // Preserve colour-compatible seeds before full refinement;
                    // otherwise six similar grayscale peaks can crowd them out.
                    double seedScore=weights==0?peak:.7*peak+.3*chroma/weights;
                    keep(seeds[candidate],new Seed(seedScore,peakX,peakY,angle,scale,flip!=0));
                }
            }
        }
        double[][] finalChannels=new double[4][CHANNELS];
        Seed[] bestPoses=new Seed[4];
        for(int candidate=0;candidate<4;candidate++)for(Seed seed:seeds[candidate]){
            if(seed==null)continue;
            for(int da=-1;da<=1;da++)for(int ds=-1;ds<=1;ds++){
                if(false)return new Result(new double[]{-1,-1,-1,-1},false);
                Transform t=new Transform(full,seed.angle+da*7.5,seed.scale+ds*.0375,seed.mirror);
                int left=Math.max(Math.max(101-t.minX,(int)edges[candidate]),seed.x-2);
                int right=Math.min(Math.min(659-t.maxX,(int)edges[candidate+1]),seed.x+2);
                int top=Math.max(Math.max(TOP-t.minY,141),seed.y-2);
                int bottom=Math.min(Math.min(BOTTOM-1-t.maxY,179),seed.y+2);
                for(int y=top;y<=bottom;y++)for(int x=left;x<=right;x++){
                    double weighted=0,weightSum=0,chroma=0,chromaWeights=0;
                    double[] channels=new double[CHANNELS];
                    for(int c=0;c<CHANNELS;c++){
                        if(!full.usable[c]){channels[c]=Double.NaN;continue;}
                        double value=correlation(pixelsByChannel[c],full,t,x+(y-TOP)*W,c);
                        channels[c]=value;
                        if(c<4){double weight=c==0?.4:.2;weighted+=weight*value;weightSum+=weight;}
                        else{chroma+=value;chromaWeights++;}
                    }
                    double score=weightSum==0?-1:weighted/weightSum;
                    // Per-RGB-channel NCC discards relative colour relationships.
                    // Opponent spatial patterns distinguish coloured hats/hair,
                    // while centering tolerates uniform blue aura/lighting shifts.
                    // Gray/flat-colour targets keep the existing score unchanged.
                    if(chromaWeights>0)score=.7*score+.3*chroma/chromaWeights;
                    if(score>best[candidate]){best[candidate]=score;finalChannels[candidate]=channels;bestPoses[candidate]=new Seed(score,x,y,seed.angle+da*7.5,seed.scale+ds*.0375,seed.mirror);}
                }
            }
        }
        // Preserve exact original-colour matches at the pose found through lighting-normalized detail.
        for(int candidate=0;candidate<4;candidate++){
            Seed pose=bestPoses[candidate];
            if(pose==null)continue;
            Transform t=new Transform(rawFull,pose.angle,pose.scale,pose.mirror);
            double rawWeighted=0,rawWeight=0,rawChroma=0,rawChromaWeight=0;
            double[] rawChannels=new double[CHANNELS];
            for(int c=0;c<CHANNELS;c++){
                if(!rawFull.usable[c]){rawChannels[c]=Double.NaN;continue;}
                double value=correlation(rawPixelsByChannel[c],rawFull,t,pose.x+(pose.y-TOP)*W,c);
                rawChannels[c]=value;
                if(c<4){double weight=c==0?.4:.2;rawWeighted+=weight*value;rawWeight+=weight;}
                else{rawChroma+=value;rawChromaWeight++;}
            }
            double rawScore=rawWeight==0?-1:rawWeighted/rawWeight;
            if(rawChromaWeight>0)rawScore=.7*rawScore+.3*rawChroma/rawChromaWeight;
            if(rawScore>best[candidate]){best[candidate]=rawScore;finalChannels[candidate]=rawChannels;}
        }
        if(false)return new Result(new double[]{-1,-1,-1,-1},false);
        int winner=0;for(int i=1;i<4;i++)if(best[i]>best[winner])winner=i;
        boolean consistent=best[winner]>=.55;
        for(int c=1;c<4;c++)if(!Double.isNaN(finalChannels[winner][c])&&finalChannels[winner][c]<=-.2)
            consistent=false;
        return new Result(best,consistent);
    }

    private static void keep(Seed[] seeds,Seed seed){
        for(int i=0;i<seeds.length;i++)if(seeds[i]==null||seed.score>seeds[i].score){
            for(int j=seeds.length-1;j>i;j--)seeds[j]=seeds[j-1];
            seeds[i]=seed;return;
        }
    }

    private static double correlation(int[] pixels,Samples s,Transform t,int base,int channel){
        double sum=0,square=0,innerSum=0,innerSquare=0,dot=0,innerDot=0;
        for(int i=0;i<s.n;i++){
            int v=pixels[base+t.offsets[i]];
            sum+=v;square+=(double)v*v;dot+=s.centered[channel][i]*v;
            if(s.inner[i]){innerSum+=v;innerSquare+=(double)v*v;innerDot+=s.innerCentered[channel][i]*v;}
        }
        double energy=square-sum*sum/s.n,innerEnergy=innerSquare-innerSum*innerSum/s.inside;
        if(energy<s.n*25||innerEnergy<s.inside*25)return -1;
        double score=.35*dot/Math.sqrt(energy*s.energy[channel])+
                .65*innerDot/Math.sqrt(innerEnergy*s.innerEnergy[channel]);
        return Math.max(-1,Math.min(1,score));
    }
    private static int[][] channels(int[] argb){
        int[][] pixelsByChannel=new int[CHANNELS][(BOTTOM-TOP)*W];
        for(int i=0;i<(BOTTOM-TOP)*W;i++){
            int color=argb[TOP*W+i];
            pixelsByChannel[0][i]=Frame.gray(color);pixelsByChannel[1][i]=(color>>>16)&255;
            pixelsByChannel[2][i]=(color>>>8)&255;pixelsByChannel[3][i]=color&255;
            pixelsByChannel[4][i]=pixelsByChannel[2][i]-pixelsByChannel[1][i];
            pixelsByChannel[5][i]=pixelsByChannel[3][i]-pixelsByChannel[2][i];
        }
        return pixelsByChannel;
    }

    private static int[] highpass(int[] input,int radius){
        int[] out=input.clone();
        highpassRegion(input,out,101,113,660,204,radius);
        highpassRegion(input,out,256,250,350,345,radius);
        return out;
    }
    private static void highpassRegion(int[] input,int[] out,int left,int top,int right,int bottom,int radius){
        int width=right-left,height=bottom-top,stride=width+1;
        int[] sum=new int[(width+1)*(height+1)];
        for(int c=0;c<3;c++){
            java.util.Arrays.fill(sum,0);
            int shift=16-8*c;
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){
                int p=(y+1)*stride+x+1;
                sum[p]=((input[(top+y)*768+left+x]>>>shift)&255)+sum[p-1]+sum[p-stride]-sum[p-stride-1];
            }
            for(int y=0;y<height;y++)for(int x=0;x<width;x++){
                int x0=Math.max(0,x-radius),x1=Math.min(width-1,x+radius)+1;
                int y0=Math.max(0,y-radius),y1=Math.min(height-1,y+radius)+1;
                int area=(x1-x0)*(y1-y0),index=(top+y)*768+left+x;
                int average=(sum[y1*stride+x1]-sum[y0*stride+x1]-sum[y1*stride+x0]+sum[y0*stride+x0])/area;
                int value=Math.max(0,Math.min(255,((input[index]>>>shift)&255)-average+128));
                out[index]=(out[index]&~(255<<shift))|(value<<shift);
            }
        }
    }
}

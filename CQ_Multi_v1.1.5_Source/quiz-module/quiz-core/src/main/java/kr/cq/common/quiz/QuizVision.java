package kr.cq.common.quiz;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
public final class QuizVision {
    private final QuizFrameCache completedAnswers = new QuizFrameCache();
    private PortraitMatcher.Search pendingSearch;
    private Frame referenceFrame;
    private int[] referenceBox;
    private double[] referenceCenters;
    private long referenceHash;
    private boolean referenceConflict;
    private final java.util.concurrent.atomic.AtomicLong resetGeneration=new java.util.concurrent.atomic.AtomicLong();
    private long appliedReset;

    /** Thread-safe lifecycle signal; mutable comparison state remains worker-owned. */
    public void reset(){resetGeneration.incrementAndGet();}

    private void clearComparison(){
        pendingSearch=null;referenceFrame=null;referenceBox=null;referenceCenters=null;referenceHash=0;referenceConflict=false;
        completedAnswers.clear();
    }
    private static final int UH = 91;
    private static final int UW = 559;
    private static final int UX = 101;
    private static final int UY = 113;
    private static final int W = 768;

    public static final class Observation {
        public final double[] centers;
        public final boolean confirm;
        public final boolean present;
        public final int rank;
        public final String reason;
        public final boolean result;
        public final double[] scores;
        public final long targetHash;
        /** Fresh evidence cannot establish that a queued answer still belongs to this question. */
        public final boolean questionConflict;

        public Observation(boolean z, int i, double[] dArr, double[] dArr2, long j, String str) {
            this(z, i, dArr, dArr2, j, str, false, false, false);
        }

        public Observation(boolean present,int rank,double[] scores,double[] centers,long hash,String reason,boolean questionConflict){
            this(present,rank,scores,centers,hash,reason,false,false,questionConflict);
        }

        private Observation(boolean z, int i, double[] dArr, double[] dArr2, long j, String str, boolean z2, boolean z3, boolean questionConflict) {
            if (i < 0 || i > 4 || (!z && i != 0)) {
                throw new IllegalArgumentException("Invalid rank");
            }
            this.present = z;
            this.rank = i;
            this.scores = (double[]) dArr.clone();
            this.centers = (double[]) dArr2.clone();
            this.targetHash = j;
            this.reason = str;
            this.result = z2;
            this.confirm = z3;
            this.questionConflict=questionConflict;
        }

        public static Observation result(boolean z) {
            return new Observation(true, 0, new double[0], new double[0], 0L, "퀴즈 성공 · 확인" + (z ? "" : " 버튼 대기"), true, z, false);
        }

        public String toString() {
            return "present=" + this.present + " rank=" + this.rank + " result=" + this.result + " confirm=" + this.confirm + " scores=" + Arrays.toString(this.scores) + " centers=" + Arrays.toString(this.centers) + " reason=" + this.reason;
        }
    }

    private static Observation none() {
        return new Observation(false, 0, new double[0], new double[0], 0L, "창 없음");
    }

    public boolean containsQuiz(Frame frame) {
        return frame != null && frame.landscape && anchor(frame.pixels, QuizTemplates.TITLE) >= 0.72d && (anchor(frame.pixels, QuizTemplates.SUCCESS) >= 0.78d || anchor(frame.pixels, QuizTemplates.QUESTION) >= 0.62d);
    }

    public Observation inspect(Frame frame) {
        return inspect(frame, 250_000_000L);
    }

    /** A depleted comparison budget still supplies fresh, inexpensive UI-presence evidence. */
    public Observation inspect(Frame frame, long comparisonBudgetNs) {
        long requestedReset=resetGeneration.get();
        if(appliedReset!=requestedReset){clearComparison();appliedReset=requestedReset;}
        long started = System.nanoTime();
        long budget = Math.max(0L, Math.min(250_000_000L, comparisonBudgetNs));
        if (frame == null || !frame.landscape || anchor(frame.pixels, QuizTemplates.TITLE) < 0.72d) {
            clearComparison();return none();
        }
        int i = 0;
        if (anchor(frame.pixels, QuizTemplates.SUCCESS) >= 0.78d) {
            clearComparison();return Observation.result(anchor(frame.pixels, QuizTemplates.RESULT_CONFIRM) >= 0.8d && cyanConfirm(frame.pixels));
        }
        if (anchor(frame.pixels, QuizTemplates.QUESTION) < 0.62d) {
            clearComparison();return none();
        }
        Observation cached = budget==0?completedAnswers.get(frame, System.nanoTime()):null;
        if (cached != null && cached.rank==0 && budget==0) return cached;
        if (budget == 0) {
            Observation presence = new Observation(true, 0, new double[0], new double[0], 0L,
                    "최신 화면 · 용사 재확인 중",true);
            completedAnswers.put(frame, presence, System.nanoTime());
            return presence;
        }
        int length = frame.pixels.length;
        int[] iArr = new int[length];
        int[] iArr2 = new int[length];
        // Only the lower target window is read by targetBox/hash; converting the
        // entire capture here wastes most of a slow device's per-frame slice.
        for(int y=249;y<346;y++)for(int x=255;x<351;x++){
            int index=y*W+x;
            iArr[index]=Frame.gray(frame.pixels[index]);iArr2[index]=(frame.pixels[index]>>>16)&255;
        }
        double[] dArrCenters = referenceFrame!=null&&sameRegion(referenceFrame,frame,101,113,660,204)?
                referenceCenters:centers(frame);
        int[] iArrTargetBox = targetBox(iArr);
        if (iArrTargetBox == null) {
            clearComparison();return new Observation(true, 0, new double[0], dArrCenters, 0L, "아래 용사 확인 중",true);
        }
        long jHash = hash(iArr2, iArrTargetBox);
        if(referenceFrame!=null){
            if(Long.bitCount(referenceHash^jHash)>10)clearComparison();
            else if(!sameTarget(referenceFrame,frame,referenceBox,iArrTargetBox)){
                completedAnswers.clear();
                return new Observation(true,0,new double[0],referenceCenters,jHash,"아래 용사 움직임 재확인 중",true);
            }
        }
        // The strip is a moving procession. Preserve its first complete ordered
        // quartet while the same lower target remains visible, even while it exits.
        if(pendingSearch!=null&&dArrCenters==referenceCenters)referenceConflict=false;
        else if(pendingSearch!=null&&fullQuartet(dArrCenters)){
            referenceConflict=!sameQuartet(referenceFrame,referenceCenters,frame,dArrCenters);
            if(referenceConflict)completedAnswers.clear();
        }
        if(pendingSearch==null){
            if(!fullQuartet(dArrCenters))
                return new Observation(true,0,new double[0],dArrCenters,jHash,"위 용사 4명 분리 중");
            referenceFrame=frame.copy();referenceBox=iArrTargetBox.clone();
            referenceCenters=dArrCenters.clone();referenceHash=jHash;
            // targetBox adds3px edge padding. Keep1px around horizontal detail
            // for matching; the original box/hash still defines question identity.
            int[] matcherBox=referenceBox.clone();matcherBox[0]+=2;matcherBox[2]-=2;
            pendingSearch=PortraitMatcher.start(frame.pixels,matcherBox,referenceCenters);
        }
        PortraitMatcher.Result progress=pendingSearch.advance(budget-(System.nanoTime()-started));
        dArrCenters=referenceCenters;jHash=referenceHash;
        if(progress==null)return new Observation(true,0,new double[0],dArrCenters,jHash,"용사 비교 계속 중");
        Match match=new Match(progress.scores,progress.colorConsistent);
        if(resetGeneration.get()!=appliedReset){
            clearComparison();return new Observation(true,0,new double[0],new double[0],0L,"최신 퀴즈 세션 확인 중",true);
        }
        double[] dArr = match.scores;
        int i3 = 0;
        for (int i4 = 1; i4 < 4; i4++) {
            if (dArr[i4] > dArr[i3]) {
                i3 = i4;
            }
        }
        double dMax = -1.0d;
        for (int i5 = 0; i5 < 4; i5++) {
            if (i5 != i3) {
                dMax = Math.max(dMax, dArr[i5]);
            }
        }
        if (dArr[i3] >= 0.5d && dArr[i3] - dMax >= 0.09d) {
            i = 4 - i3;
        }
        int i6 = i;
        if (i6 > 0 && !match.colorConsistent) {
            clearComparison();return new Observation(true, 0, dArr, dArrCenters, jHash, "용사 색상 재확인 중");
        }
        Observation answer = new Observation(true, i6, dArr, dArrCenters, jHash, i6 == 0 ? "용사 비교 중" : "후보 " + i6 + "등");
        // A completed weak pose must not freeze this moving question forever.
        // Wait for another complete visible quartet and compare it from scratch.
        if(i6==0||dArr[i3]<.58||dArr[i3]-dMax<.10)clearComparison();
        else if(referenceConflict)return new Observation(true,0,new double[0],dArrCenters,jHash,"위 용사 순서 재확인 중",true);
        return answer;
    }

    private static boolean fullQuartet(double[] centers){
        // Leave a full head-width margin at both strip edges. Cut-off heroes and
        // confetti can otherwise be miscounted as a fresh ordered quartet.
        return centers.length==4&&centers[0]>=UX+32&&centers[3]<=UX+UW-32;
    }

    private static boolean sameRegion(Frame before,Frame after,int left,int top,int right,int bottom){
        for(int y=top;y<bottom;y++)for(int x=left;x<right;x++)
            if(before.pixels[y*W+x]!=after.pixels[y*W+x])return false;
        return true;
    }

    private static boolean sameTarget(Frame before,Frame after,int[] box,int[] currentBox){
        // Centered channel correlation tolerates broad aura brightness and small idle
        // motion. It is question identity only, never answer confidence.
        if(sameRegion(before,after,256,250,350,345))return true;
        return patchSimilarity(before,after,box[0],box[1],box[2]-box[0]+1,
                (int)((box[3]-box[1]+1)*.58),
                ((currentBox[0]+currentBox[2])-(box[0]+box[2]))/2,currentBox[1]-box[1],3)>=.83;
    }

    private static boolean sameQuartet(Frame before,double[] oldCenters,Frame after,double[] newCenters){
        int changed=0;
        for(int i=0;i<4;i++){
            int left=(int)Math.round(oldCenters[i])-12;
            int dx=(int)Math.round(newCenters[i]-oldCenters[i]);
            if(dx==0&&sameRegion(before,after,left,139,left+25,182))continue;
            if(patchSimilarity(before,after,left,139,25,43,dx,0,4)<.45)changed++;
        }
        // One animated portrait/occlusion is inconclusive; two different slots
        // establish a changed ordered reference rather than horizontal travel.
        return changed<2;
    }

    private static double patchSimilarity(Frame before,Frame after,int left,int top,int width,int height,
            int moveX,int moveY,int radius){
        return patchSimilarity(before,after,left,top,width,height,moveX,moveY,radius,2);
    }
    private static double patchSimilarity(Frame before,Frame after,int left,int top,int width,int height,
            int moveX,int moveY,int radius,int step){
        double best=-1;
        for(int oy=-radius;oy<=radius;oy++)for(int ox=-radius;ox<=radius;ox++){
            double score=0,weights=0;int usable=0;
            for(int channel=0;channel<4;channel++){
                double a=0,b=0,aa=0,bb=0,ab=0;int n=0;
                for(int y=0;y<height;y+=step)for(int x=0;x<width;x+=step){
                    int ax=left+x,ay=top+y,bx=ax+moveX+ox,by=ay+moveY+oy;
                    if(ax<0||ax>=768||bx<0||bx>=768||ay<0||ay>=432||by<0||by>=432)continue;
                    int ca=before.pixels[ay*768+ax],cb=after.pixels[by*768+bx];
                    double va=channel==0?Frame.gray(ca):(ca>>>(24-8*channel))&255;
                    double vb=channel==0?Frame.gray(cb):(cb>>>(24-8*channel))&255;
                    a+=va;b+=vb;aa+=va*va;bb+=vb*vb;ab+=va*vb;n++;
                }
                double ea=aa-a*a/n,eb=bb-b*b/n;
                if(ea>=n*25&&eb>=n*25){double weight=channel==0?.4:.2;score+=weight*(ab-a*b/n)/Math.sqrt(ea*eb);weights+=weight;usable++;}
            }
            if(usable>=3)best=Math.max(best,score/weights);
        }
        return best;
    }

    private static boolean cyanConfirm(int[] iArr) {
        int i = 0;
        int i2 = 0;
        for (int i3 = 332; i3 < 369; i3 += 3) {
            for (int i4 = 324; i4 < 444; i4 += 3) {
                int i5 = iArr[(i3 * 768) + i4];
                int i6 = (i5 >> 16) & 255;
                int i7 = (i5 >> 8) & 255;
                int i8 = i5 & 255;
                i2++;
                if (i6 < 130 && i7 > 125 && i8 > 150 && i8 - i6 > 35 && i7 - i6 > 30) {
                    i++;
                }
            }
        }
        return ((double) i) >= ((double) i2) * 0.55d;
    }

    private static double anchor(int[] iArr, QuizTemplates.Anchor anchor) {
        double dMax = -1.0d;
        int i = -3;
        while (true) {
            if (i > 3) {
                return dMax;
            }
            int i2 = -3;
            for (int i3 = 3; i2 <= i3; i3 = 3) {
                double d = 0.0d;
                double d2 = 0.0d;
                double d3 = 0.0d;
                int i4 = 0;
                for (int i5 = 0; i5 < anchor.height; i5 += 2) {
                    int i6 = 0;
                    while (i6 < anchor.width) {
                        int i7 = i;
                        double dGray = Frame.gray(iArr[((anchor.y + i5 + i) * 768) + anchor.x + i6 + i2]);
                        d2 += dGray;
                        double d4 = d + (dGray * dGray);
                        d3 += dGray * anchor.centered[i4];
                        i6 += 2;
                        i = i7;
                        i4++;
                        d = d4;
                    }
                }
                int i8 = i;
                double d5 = d - ((d2 * d2) / ((double) i4));
                if (d5 > i4 * 25) {
                    dMax = Math.max(dMax, d3 / Math.sqrt(d5 * anchor.energy));
                }
                i2++;
                i = i8;
            }
            i++;
        }
    }

    /** Finds the four upper portraits using the original UI region and thresholds. */
    private static double[] centers(Frame frame) {
        int size = UW * UH;
        boolean[] foreground = new boolean[size];
        int[] grayPixels=new int[size];
        boolean[] visited = new boolean[size];
        boolean[] eligibleColumns = new boolean[UW];
        int[] queue = new int[size];
        for (int y = 0; y < UH; y++) {
            for (int x = 0; x < UW; x++) {
                int color = frame.pixels[(y + UY) * W + x + UX];
                int r = (color >> 16) & 255;
                int g = (color >> 8) & 255;
                int b = color & 255;
                int gray = Frame.gray(color);
                grayPixels[y*UW+x]=gray;
                foreground[y * UW + x] =
                        (Math.max(r, Math.max(g, b)) - Math.min(r, Math.min(g, b)) > 27
                                && gray < 218) || gray < 85;
            }
        }
        boolean[] closed = close(foreground);
        for (int index = 0; index < size; index++) {
            if (!closed[index] || visited[index]) {
                continue;
            }
            queue[0] = index;
            visited[index] = true;
            int head = 0;
            int tail = 1;
            int minX = UW;
            int maxX = 0;
            int minY = UH;
            int maxY = 0;
            while (head < tail) {
                int current = queue[head++];
                int x = current % UW;
                int y = current / UW;
                minX = Math.min(minX, x);
                maxX = Math.max(maxX, x);
                minY = Math.min(minY, y);
                maxY = Math.max(maxY, y);
                for (int neighborY = Math.max(0, y - 1);
                        neighborY <= Math.min(90, y + 1); neighborY++) {
                    for (int neighborX = Math.max(0, x - 1);
                            neighborX <= Math.min(558, x + 1); neighborX++) {
                        int neighbor = neighborY * UW + neighborX;
                        if (closed[neighbor] && !visited[neighbor]) {
                            visited[neighbor] = true;
                            queue[tail++] = neighbor;
                        }
                    }
                }
            }
            if (tail >= 100 && maxX - minX >= 11 && maxY - minY >= 24 && maxY >= 48) {
                for (int x = Math.max(0, minX - 3); x <= Math.min(558, maxX + 3); x++) {
                    eligibleColumns[x] = true;
                }
            }
        }
        double[] edges = new double[size];
        for (int y = 1; y < 90; y++) {
            for (int x = 1; x < 558; x++) {
                int index = y * UW + x;
                if (foreground[index]) {
                    int a=grayPixels[index-UW-1],b=grayPixels[index-UW],c=grayPixels[index-UW+1];
                    int d=grayPixels[index-1],e=grayPixels[index+1];
                    int f=grayPixels[index+UW-1],g=grayPixels[index+UW],h=grayPixels[index+UW+1];
                    int gradientX=-a+c-2*d+2*e-f+h;
                    int gradientY=-a-2*b-c+f+2*g+h;
                    edges[index] = Math.min(350, Math.abs(gradientX) + Math.abs(gradientY));
                }
            }
        }
        double[] primary = peaks(edges, eligibleColumns, 0.45d);
        double[] secondary = peaks(edges, eligibleColumns, 0.35d);
        if (primary.length != 4) {
            return new double[0];
        }
        boolean stable = secondary.length == 4;
        if (stable) {
            for (int i = 0; i < 4; i++) {
                if (Math.abs(primary[i] - secondary[i]) > 12.740000000000002d) {
                    stable = false;
                }
            }
        }
        if (!stable) {
            double minimumGap = 559.0d;
            double maximumGap = 0.0d;
            for (int i = 1; i < 4; i++) {
                minimumGap = Math.min(minimumGap, primary[i] - primary[i - 1]);
                maximumGap = Math.max(maximumGap, primary[i] - primary[i - 1]);
            }
            if (maximumGap > minimumGap * 1.65d) {
                return new double[0];
            }
            for (int i = 0; i < 4; i++) {
                double strength = 0;
                int supportedRows = 0;
                for (int y = 32; y < 86; y++) {
                    double rowStrength = 0;
                    for (int x = ((int) primary[i]) - UX - 4;
                            x <= ((int) primary[i]) - UX + 4; x++) {
                        if (x >= 0 && x < UW) {
                            rowStrength += edges[y * UW + x];
                        }
                    }
                    strength += rowStrength;
                    if (rowStrength >= 150) supportedRows++;
                }
                // Hair/hat decoration can add a second peak within one portrait.
                // Each portrait must have its own vertical evidence; different
                // heroes need not have similar texture or contrast strengths.
                if (supportedRows < 18 || strength < 9 * 46 * 30) {
                    return new double[0];
                }
            }
        }
        if (primary[0] < 117.0d || primary[3] > 643.0d) {
            return new double[0];
        }
        for (int i = 1; i < 4; i++) {
            if (primary[i] - primary[i - 1] > 60.06d) {
                return new double[0];
            }
        }
        return primary;
    }

    private static boolean[] close(boolean[] input){
        // Exact separable3x3 dilation then erosion, with the same clipped borders.
        boolean[] horizontal=new boolean[input.length],vertical=new boolean[input.length];
        for(int y=0;y<UH;y++)for(int x=0;x<UW;x++){
            int i=y*UW+x;horizontal[i]=input[i]||input[y*UW+(x==0?0:x-1)]||input[y*UW+(x==UW-1?x:x+1)];
        }
        for(int y=0;y<UH;y++)for(int x=0;x<UW;x++){
            int i=y*UW+x;vertical[i]=horizontal[i]||horizontal[(y==0?0:y-1)*UW+x]||horizontal[(y==UH-1?y:y+1)*UW+x];
        }
        for(int y=0;y<UH;y++)for(int x=0;x<UW;x++){
            int i=y*UW+x;horizontal[i]=vertical[i]&&vertical[y*UW+(x==0?0:x-1)]&&vertical[y*UW+(x==UW-1?x:x+1)];
        }
        for(int y=0;y<UH;y++)for(int x=0;x<UW;x++){
            int i=y*UW+x;vertical[i]=horizontal[i]&&horizontal[(y==0?0:y-1)*UW+x]&&horizontal[(y==UH-1?y:y+1)*UW+x];
        }
        return vertical;
    }
    private static double[] peaks(double[] dArr, boolean[] zArr, double d) {
        char c;
        boolean z;
        int i = UW;
        double[] dArr2 = new double[UW];
        final double[] dArr3 = new double[UW];
        int i2 = (int) (91.0d * d);
        int i3 = 0;
        for (int i4 = 0; i4 < UW; i4++) {
            if (zArr[i4]) {
                for (int i5 = i2; i5 < 86; i5++) {
                    dArr2[i4] = dArr2[i4] + dArr[(i5 * UW) + i4];
                }
            }
        }
        int i6 = 4;
        for (int i7 = 4; i7 < 555; i7++) {
            for (int i8 = -4; i8 <= 4; i8++) {
                dArr3[i7] = dArr3[i7] + (dArr2[i7 + i8] / 9.0d);
            }
        }
        ArrayList arrayList = new ArrayList();
        for (int i9 = 4; i9 < 555; i9++) {
            if (zArr[i9] && dArr3[i9] > (86 - i2) * 30 && dArr3[i9] >= dArr3[i9 - 1] && dArr3[i9] > dArr3[i9 + 1]) {
                arrayList.add(Integer.valueOf(i9));
            }
        }
        Collections.sort(arrayList, new Comparator() {
            @Override // java.util.Comparator
            public final int compare(Object obj, Object obj2) {
                double[] dArr4 = dArr3;
                return Double.compare(dArr4[((Integer) obj2).intValue()], dArr4[((Integer) obj).intValue()]);
            }
        });
        ArrayList arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (true) {
            c = 1;
            if (!it.hasNext()) {
                break;
            }
            int iIntValue = ((Integer) it.next()).intValue();
            Iterator it2 = arrayList2.iterator();
            while (it2.hasNext()) {
                if (Math.abs(((Integer) it2.next()).intValue() - iIntValue) < 23.205000000000002d) {
                    c = 0;
                }
            }
            if (c != 0) {
                arrayList2.add(Integer.valueOf(iIntValue));
            }
        }
        if (arrayList2.size() < 4) {
            return new double[0];
        }
        Collections.sort(arrayList2);
        double d2 = -1.0d;
        int[] iArr = null;
        int i10 = 0;
        while (true) {
            int i11 = i10 + 3;
            if (i11 >= arrayList2.size()) {
                break;
            }
            int[] iArr2 = new int[i6];
            iArr2[i3] = ((Integer) arrayList2.get(i10)).intValue();
            int i12 = i10 + 1;
            iArr2[c] = ((Integer) arrayList2.get(i12)).intValue();
            iArr2[2] = ((Integer) arrayList2.get(i10 + 2)).intValue();
            iArr2[3] = ((Integer) arrayList2.get(i11)).intValue();
            double d3 = 0.0d;
            int iMin = i;
            int iMax = i3;
            int i13 = iMax;
            while (i13 < i6) {
                d3 += dArr3[iArr2[i13]];
                if (i13 > 0) {
                    int i14 = i13 - 1;
                    iMin = Math.min(iMin, iArr2[i13] - iArr2[i14]);
                    iMax = Math.max(iMax, iArr2[i13] - iArr2[i14]);
                }
                i13++;
                i6 = 4;
            }
            double d4 = d3;
            double d5 = iMax;
            if (d5 <= 60.06d && d5 <= ((double) iMin) * 2.0d) {
                if (i10 > 0) {
                    int i15 = i10 - 1;
                    if (iArr2[0] - ((Integer) arrayList2.get(i15)).intValue() >= 36.4d || dArr3[((Integer) arrayList2.get(i15)).intValue()] <= dArr3[iArr2[0]] * 0.72d) {
                        z = false;
                    } else {
                        z = true;
                    }
                } else {
                    z = false;
                }
                int i16 = i10 + 4;
                if (i16 < arrayList2.size() && ((Integer) arrayList2.get(i16)).intValue() - iArr2[3] < 36.4d && dArr3[((Integer) arrayList2.get(i16)).intValue()] > dArr3[iArr2[3]] * 0.72d) {
                    z = true;
                }
                if (!z && d4 > d2) {
                    iArr = iArr2;
                    d2 = d4;
                }
            }
            i10 = i12;
            i = UW;
            i3 = 0;
            i6 = 4;
            c = 1;
        }
        if (iArr == null) {
            return new double[0];
        }
        double[] dArr4 = new double[4];
        for (int i17 = 0; i17 < 4; i17++) {
            dArr4[i17] = iArr[i17] + UX;
        }
        return dArr4;
    }

    private static int[] targetBox(int[] iArr) {
        int i;
        int[] iArr2 = new int[768];
        int[] iArr3 = new int[Frame.HEIGHT];
        int i2 = 0;
        for (int i3 = 254; i3 < 341; i3++) {
            for (int i4 = 260; i4 < 345; i4++) {
                int i5 = (i3 * 768) + i4;
                int i6 = i5 - 768;
                int i7 = i6 - 1;
                int i8 = i6 + 1;
                int i9 = (((-iArr[i7]) + iArr[i8]) - (iArr[i5 - 1] * 2)) + (iArr[i5 + 1] * 2);
                int i10 = i5 + 768;
                int i11 = i10 - 1;
                int i12 = i10 + 1;
                int i13 = (i9 - iArr[i11]) + iArr[i12];
                int i14 = (((-iArr[i7]) - (iArr[i6] * 2)) - iArr[i8]) + iArr[i11] + (iArr[i10] * 2) + iArr[i12];
                if ((i13 * i13) + (i14 * i14) > 10000) {
                    iArr2[i4] = iArr2[i4] + 1;
                    iArr3[i3] = iArr3[i3] + 1;
                    i2++;
                }
            }
        }
        if (i2 < 45) {
            return null;
        }
        int iQuantile = quantile(iArr2, i2, 0.02d) - 3;
        int iQuantile2 = quantile(iArr2, i2, 0.98d) + 3;
        int iQuantile3 = quantile(iArr3, i2, 0.02d) - 3;
        int iQuantile4 = quantile(iArr3, i2, 0.98d) + 3;
        int i15 = iQuantile2 - iQuantile;
        if (i15 < 14 || (i = iQuantile4 - iQuantile3) < 25 || i15 > 83 || i > 86) {
            return null;
        }
        return new int[]{iQuantile, iQuantile3, iQuantile2, iQuantile4};
    }

    private static int quantile(int[] iArr, int i, double d) {
        int i2 = 0;
        for (int i3 = 0; i3 < iArr.length; i3++) {
            i2 += iArr[i3];
            if (i2 >= ((double) i) * d) {
                return i3;
            }
        }
        return iArr.length - 1;
    }

    private static long hash(int[] iArr, int[] iArr2) {
        int[] iArr3 = new int[8];
        int i = (int) (((double) ((iArr2[3] - iArr2[1]) + 1)) * 0.58d);
        int i2 = (iArr2[2] - iArr2[0]) + 1;
        int i3 = 0;
        for (int i4 = 0; i4 < i; i4++) {
            int i5 = 0;
            while (i5 < i2) {
                double d = (((double) i5) - (((double) (i2 - 1)) / 2.0d)) / (((double) i2) * 0.48d);
                int[] iArr4 = iArr3;
                double d2 = (((double) i4) - (((double) (i - 1)) / 2.0d)) / (((double) i) * 0.5d);
                if ((d * d) + (d2 * d2) <= 1.0d) {
                    int i6 = iArr[(((iArr2[1] + i4) * 768) + iArr2[0]) + i5] / 32;
                    iArr4[i6] = iArr4[i6] + 1;
                    i3++;
                }
                i5++;
                iArr3 = iArr4;
            }
        }
        int[] iArr5 = iArr3;
        long j = 0;
        if (i3 == 0) {
            return 0L;
        }
        for (int i7 = 0; i7 < 8; i7++) {
            for (int i8 = 0; i8 < Math.min(8, (int) Math.round((((double) iArr5[i7]) * 32.0d) / ((double) i3))); i8++) {
                j |= 1L << ((i7 * 8) + i8);
            }
        }
        return j;
    }

    private static final class Match {
        final boolean colorConsistent;
        final double[] scores;

        Match(double[] dArr, boolean z) {
            this.scores = dArr;
            this.colorConsistent = z;
        }
    }

    private static Match match(int[] red, int[] argb, int[] box, double[] centers) {
        PortraitMatcher.Result result=PortraitMatcher.match(argb,box,centers);
        return new Match(result.scores,result.colorConsistent);
    }

    private static Match match(int[] red, int[] argb, int[] box, double[] centers, long budgetNs) {
        PortraitMatcher.Result result=PortraitMatcher.match(argb,box,centers,budgetNs);
        return new Match(result.scores,result.colorConsistent);
    }

    private static double channelScore(int[] iArr, int i, int[] iArr2, boolean[] zArr, int i2, int i3, int[] iArr3, int i4) {
        int i5 = i2;
        double d = 0.0d;
        double d2 = 0.0d;
        double d3 = 0.0d;
        double d4 = 0.0d;
        for (int i6 = 0; i6 < i5; i6++) {
            double d5 = (iArr[iArr2[i6]] >> i) & 255;
            d += d5;
            double d6 = (iArr[i4 + iArr3[i6]] >> i) & 255;
            d3 += d6;
            if (zArr[i6]) {
                d2 += d5;
                d4 += d6;
            }
        }
        double d7 = i5;
        double d8 = d / d7;
        double d9 = i3;
        double d10 = d2 / d9;
        double d11 = d3 / d7;
        double d12 = d4 / d9;
        int i7 = 0;
        double d13 = 0.0d;
        double d14 = 0.0d;
        double d15 = 0.0d;
        double d16 = 0.0d;
        double d17 = 0.0d;
        double d18 = 0.0d;
        while (i7 < i5) {
            double d19 = d15;
            double d20 = ((double) ((iArr[iArr2[i7]] >> i) & 255)) - d8;
            double d21 = d8;
            double d22 = ((double) ((iArr[i4 + iArr3[i7]] >> i) & 255)) - d11;
            d13 += d20 * d20;
            d16 += d22 * d22;
            d14 += d20 * d22;
            if (zArr[i7]) {
                double d23 = ((double) ((iArr[iArr2[i7]] >> i) & 255)) - d10;
                double d24 = ((double) ((iArr[i4 + iArr3[i7]] >> i) & 255)) - d12;
                d19 += d23 * d23;
                d17 += d24 * d24;
                d18 += d23 * d24;
            }
            d15 = d19;
            i7++;
            i5 = i2;
            d8 = d21;
        }
        double d25 = d15;
        double d26 = i2 * 25;
        if (d13 < d26) {
            return Double.NaN;
        }
        double d27 = i3 * 25;
        if (d25 < d27) {
            return Double.NaN;
        }
        if (d16 < d26 || d17 < d27) {
            return -1.0d;
        }
        return ((d14 * 0.35d) / Math.sqrt(d16 * d13)) + ((d18 * 0.65d) / Math.sqrt(d17 * d25));
    }
}

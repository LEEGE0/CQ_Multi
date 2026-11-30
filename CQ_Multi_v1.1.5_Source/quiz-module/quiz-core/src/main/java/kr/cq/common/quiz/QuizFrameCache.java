package kr.cq.common.quiz;

/** One-second comparison/presence cache. Every portrait pixel is rechecked on each lookup. */
final class QuizFrameCache {
    private long key,storedAt;
    private QuizVision.Observation result;
    QuizVision.Observation get(Frame frame,long now){
        if(result==null||frame==null||!frame.landscape||now<storedAt||now-storedAt>1_000_000_000L)return null;
        return fingerprint(frame)==key?result:null;
    }
    void put(Frame frame,QuizVision.Observation observation,long now){
        if(observation==null||!observation.present||observation.result)return;
        key=fingerprint(frame);storedAt=now;result=observation;
    }
    void clear(){result=null;key=0;storedAt=0;}
    private static long fingerprint(Frame frame){
        long hash=0xcbf29ce484222325L;
        for(int y=113;y<204;y++)for(int x=101;x<660;x++)
            hash=(hash^(frame.pixels[y*768+x]&0xffffffffL))*0x100000001b3L;
        // Include the entire lower portrait, not just its histogram/head samples.
        for(int y=250;y<345;y++)for(int x=256;x<350;x++)
            hash=(hash^(frame.pixels[y*768+x]&0xffffffffL))*0x100000001b3L;
        return hash;
    }
}

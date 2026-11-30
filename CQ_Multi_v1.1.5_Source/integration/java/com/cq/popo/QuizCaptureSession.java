package com.cq.popo;

import java.util.Arrays;
import java.util.concurrent.atomic.AtomicLong;
import kr.cq.common.quiz.Frame;
import kr.cq.common.quiz.QuizVision;

/** Immutable request provenance; recognition state is owned by one capture worker. */
public final class QuizCaptureSession {
    public static final class Token {
        private final QuizCaptureSession owner;
        private final long generation;
        public final int session;
        private final int[] source;
        private Token(QuizCaptureSession owner,long generation,int session,int[] source){
            this.owner=owner;this.generation=generation;this.session=session;this.source=source.clone();
        }
    }
    private final QuizVision vision;
    private final AtomicLong generation=new AtomicLong();
    private long appliedGeneration=Long.MIN_VALUE;
    private int appliedSession;
    private int[] appliedSource,appliedGeometry;

    public QuizCaptureSession(QuizVision vision){
        if(vision==null)throw new IllegalArgumentException("vision required");
        this.vision=vision;
    }
    /** Main capture-request path, before queuing the screenshot worker. */
    public Token capture(int session,int[] source){
        if(source==null)throw new IllegalArgumentException("source required");
        return new Token(this,generation.get(),session,source);
    }
    /** Safe across the host and recognition worker; old queued work cannot regain validity. */
    public void reset(){generation.incrementAndGet();vision.reset();}
    public boolean current(Token token,int session){
        return token!=null&&token.owner==this&&token.generation==generation.get()&&token.session==session;
    }
    /** Serialize old/new service workers; reset stays atomic and never waits for this monitor. */
    public synchronized QuizVision.Observation inspect(Token token,Frame frame,long budgetNs,int[] geometry){
        if(token==null||!current(token,token.session))return stale();
        if(geometry==null)throw new IllegalArgumentException("geometry required");
        if(appliedGeneration!=token.generation||appliedSession!=token.session||
                !Arrays.equals(appliedSource,token.source)||!Arrays.equals(appliedGeometry,geometry)){
            vision.reset();
            appliedGeneration=token.generation;appliedSession=token.session;
            appliedSource=token.source.clone();appliedGeometry=geometry.clone();
        }
        if(!current(token,token.session))return stale();
        QuizVision.Observation observation=vision.inspect(frame,budgetNs);
        return current(token,token.session)?observation:stale();
    }
    private static QuizVision.Observation stale(){
        return new QuizVision.Observation(false,0,new double[0],new double[0],0L,"이전 캡처 무효화");
    }
}

package com.cq.popo.core;
public final class SessionGate {public boolean active=true;public int session=7;public boolean accepts(int token,String target){return active&&token==session&&"game".equals(target);}}

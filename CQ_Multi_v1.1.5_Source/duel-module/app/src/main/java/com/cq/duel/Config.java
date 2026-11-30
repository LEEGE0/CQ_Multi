package com.cq.duel;
import android.content.Context;
import android.content.SharedPreferences;
public final class Config {
    public String gamePackage="",gameLabel="게임을 선택해주세요";
    public int ax=1930,ay=855,bx=1915,by=1020,intervalMs=120;
    public static Config load(Context c){
        SharedPreferences p=c.getSharedPreferences("duel",0);Config v=new Config();
        v.gamePackage=p.getString("package","");v.gameLabel=p.getString("label",v.gameLabel);
        v.ax=p.getInt("ax",1930);v.ay=p.getInt("ay",855);v.bx=p.getInt("bx",1915);v.by=p.getInt("by",1020);v.intervalMs=p.getInt("interval",120);return v;
    }
    public void save(Context c){c.getSharedPreferences("duel",0).edit().putString("package",gamePackage).putString("label",gameLabel).putInt("ax",ax).putInt("ay",ay).putInt("bx",bx).putInt("by",by).putInt("interval",intervalMs).apply();}
    public boolean valid(){return !gamePackage.isEmpty()&&ax>=210&&ax<2130&&bx>=210&&bx<2130&&ay>=0&&ay<1080&&by>=0&&by<1080&&intervalMs>=80&&intervalMs<=2000;}
}

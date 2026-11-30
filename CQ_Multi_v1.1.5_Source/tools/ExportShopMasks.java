import com.cq.popo.ShopItemMatcher;
import com.cq.popo.core.RgbImage;
import java.awt.image.BufferedImage;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.HashMap;
import java.util.Map;
import javax.imageio.ImageIO;

/** Desktop-only evidence export; never included in Android production classes. */
final class ExportShopMasks {
    public static void main(String[] args) throws Exception {
        Path root=Paths.get(args[0]),destination=Paths.get(args[1]);
        Files.createDirectories(destination);
        Map<String,RgbImage> templates=new HashMap<>();
        String[] names={"ticket_icon","key_icon","ticket_word","key_word","buy_ticket_icon","buy_key_icon","buy_ticket_word","buy_key_word"};
        for(String name:names){
            BufferedImage image=ImageIO.read(root.resolve("app/assets/templates/"+name+".png").toFile());
            templates.put(name,new RgbImage(image.getWidth(),image.getHeight(),image.getRGB(0,0,image.getWidth(),image.getHeight(),null,0,image.getWidth())));
        }
        ShopItemMatcher matcher=new ShopItemMatcher(templates);
        for(String name:names){
            RgbImage source=templates.get(name);boolean[] foreground=matcher.foregroundMask(name);
            if(foreground.length!=source.pixels.length)throw new AssertionError("mask dimensions: "+name);
            BufferedImage image=new BufferedImage(source.width,source.height,BufferedImage.TYPE_INT_ARGB);
            for(int i=0;i<foreground.length;i++)if(foreground[i])image.setRGB(i%source.width,i/source.width,source.pixels[i]|0xff000000);
            ImageIO.write(image,"PNG",destination.resolve(name+".png").toFile());
        }
        System.out.println("Exported actual matcher foreground masks: "+names.length);
    }
}

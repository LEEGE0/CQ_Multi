import com.android.apksig.ApkSigner;
import com.android.apksig.ApkVerifier;
import java.io.File;
import java.io.FileInputStream;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.nio.charset.StandardCharsets;
import java.security.KeyStore;
import java.security.MessageDigest;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.Collections;

/** Small CLI over Google's apksig library; password is read from a local file. */
public final class SignApk {
    public static void main(String[] args) throws Exception {
        if(args.length==5 && args[0].equals("sign")) {
            char[] password=new String(Files.readAllBytes(Paths.get(args[2])),
                    StandardCharsets.UTF_8).trim().toCharArray();
            KeyStore store=KeyStore.getInstance("PKCS12");
            try(FileInputStream in=new FileInputStream(args[1])){store.load(in,password);}
            String alias="cq-popo-v2";
            PrivateKey key=(PrivateKey)store.getKey(alias,password);
            X509Certificate certificate=(X509Certificate)store.getCertificate(alias);
            ApkSigner.SignerConfig signer=new ApkSigner.SignerConfig.Builder(alias,key,
                    Collections.singletonList(certificate)).build();
            new ApkSigner.Builder(Collections.singletonList(signer))
                    .setInputApk(new File(args[3])).setOutputApk(new File(args[4]))
                    .setMinSdkVersion(30).setV1SigningEnabled(true).setV2SigningEnabled(true)
                    .setV3SigningEnabled(true).setV4SigningEnabled(false).build().sign();
            verify(args[4]);
        } else if(args.length==2 && args[0].equals("verify")) {
            verify(args[1]);
        } else throw new IllegalArgumentException("sign KEYSTORE PASSWORD_FILE INPUT OUTPUT | verify APK");
    }
    private static void verify(String file) throws Exception {
        ApkVerifier.Result result=new ApkVerifier.Builder(new File(file)).build().verify();
        for(Object e:result.getErrors())System.err.println("ERROR: "+e);
        for(Object e:result.getWarnings())System.out.println("WARNING: "+e);
        if(!result.isVerified())throw new IllegalStateException("APK signature verification failed");
        System.out.println("Verified APK: "+file);
        System.out.println("v1="+result.isVerifiedUsingV1Scheme()+" v2="+
                result.isVerifiedUsingV2Scheme()+" v3="+result.isVerifiedUsingV3Scheme());
        for(X509Certificate cert:result.getSignerCertificates()){
            byte[] digest=MessageDigest.getInstance("SHA-256").digest(cert.getEncoded());
            StringBuilder hex=new StringBuilder();for(byte b:digest)hex.append(String.format("%02x",b&255));
            System.out.println("Signer certificate SHA-256: "+hex);
        }
        for(int[] range:new int[][]{{18,23},{24,27},{28,34}}) {
            ApkVerifier.Result scheme=new ApkVerifier.Builder(new File(file))
                    .setMinCheckedPlatformVersion(range[0]).setMaxCheckedPlatformVersion(range[1])
                    .build().verify();
            if(!scheme.isVerified())throw new IllegalStateException("Scheme verification failed: "+scheme.getErrors());
            System.out.println("Signature check API "+range[0]+"-"+range[1]+": v1="+
                    scheme.isVerifiedUsingV1Scheme()+" v2="+scheme.isVerifiedUsingV2Scheme()+
                    " v3="+scheme.isVerifiedUsingV3Scheme());
        }
    }
}

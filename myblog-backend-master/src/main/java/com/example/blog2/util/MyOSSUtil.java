package com.example.blog2.util;

import com.aliyun.oss.ClientBuilderConfiguration;
import com.aliyun.oss.OSS;
import com.aliyun.oss.OSSClientBuilder;
import com.aliyun.oss.common.auth.CredentialsProvider;
import com.aliyun.oss.common.auth.DefaultCredentialProvider;
import com.aliyun.oss.common.comm.SignVersion;
import com.aliyun.oss.model.PutObjectRequest;
import com.aliyun.oss.model.PutObjectResult;

import java.io.InputStream;
import java.net.URL;
import java.util.Date;

public class MyOSSUtil {
    // 填写Bucket名称，例如examplebucket。
//     static String bucketName = "zhq-bucket1";

    public static OSS getOss(String bucketName){
        if(bucketName==null||bucketName.equals("")) bucketName = "zhq-bucket1";
        // Endpoint以华东1（杭州）为例，其它Region请按实际情况填写。
        String endpoint = "https://oss-cn-beijing.aliyuncs.com";
//        // 从环境变量中获取访问凭证。运行本代码示例之前，请确保已设置环境变量OSS_ACCESS_KEY_ID和OSS_ACCESS_KEY_SECRET。
//        EnvironmentVariableCredentialsProvider credentialsProvider = CredentialsProviderFactory.newEnvironmentVariableCredentialsProvider();

        //使用静态配置
        String accessKeyId = "";
        String accessKeySecret = "";
        CredentialsProvider credentialsProvider = new DefaultCredentialProvider(accessKeyId, accessKeySecret);

        // 填写Bucket所在地域。以华东1（杭州）为例，Region填写为cn-hangzhou。
        String region = "cn-beijing";

        // 创建OSSClient实例。
        ClientBuilderConfiguration clientBuilderConfiguration = new ClientBuilderConfiguration();
        clientBuilderConfiguration.setSignatureVersion(SignVersion.V4);
        OSS ossClient = OSSClientBuilder.create()
                .endpoint(endpoint)
                .credentialsProvider(credentialsProvider)
                .clientConfiguration(clientBuilderConfiguration)
                .region(region)
                .build();
        return ossClient;
    }

    public static OSS getOss(){
        return getOss(null);
    }
    //上传图片
    public static void uploadPicture(InputStream inputStream,String objectName,String bucketName) throws Exception {
        if(bucketName==null||bucketName.equals("")) bucketName="zhq-bucket1";
        OSS ossClient=getOss(bucketName);
        try {
            // 创建PutObjectRequest对象。
            PutObjectRequest putObjectRequest = new PutObjectRequest(bucketName, objectName, inputStream);
            // 创建PutObject请求。
            PutObjectResult result = ossClient.putObject(putObjectRequest);
        } catch (Exception e) {
//            e.printStackTrace();
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }
    }

    public static void uploadPicture(InputStream inputStream,String objectName) throws Exception {
        uploadPicture(inputStream,objectName,null);
    }


    public static String getUrl(String objectName,String bucketName) {
        //用来测试生成get方法的签名url发送给别人使用
        String url=null;
        if(bucketName==null||bucketName.equals("")) bucketName="zhq-bucket1";
        OSS ossClient=getOss(bucketName);
        try {
            // 设置签名URL过期时间，单位为毫秒。本示例以设置过期时间为1小时为例。
            Date expiration = new Date(new Date().getTime() + 3600 * 1000L);
            // 生成以GET方法访问的签名URL。本示例没有额外请求头，其他人可以直接通过浏览器访问相关内容。
            url = ossClient.generatePresignedUrl(bucketName, objectName, expiration).toString();
//            System.out.println(url+"\n");
        }  catch (Exception e) {
//            e.printStackTrace();
            url="";
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }
        return url;
    }

    public static String getUrl(String objectName) {
        return getUrl(objectName,null);
    }


}

package com.example.blog2.util;

import com.aliyun.oss.ClientBuilderConfiguration;
import com.aliyun.oss.OSS;
import com.aliyun.oss.OSSClientBuilder;
import com.aliyun.oss.common.auth.CredentialsProvider;
import com.aliyun.oss.common.auth.DefaultCredentialProvider;
import com.aliyun.oss.common.comm.SignVersion;
import com.aliyun.oss.model.PutObjectRequest;
import com.aliyun.oss.model.PutObjectResult;
import io.github.cdimascio.dotenv.Dotenv;

import java.io.InputStream;
import java.util.Date;







public class MyOSSUtil2 {

    Dotenv dotenv = Dotenv.load();

    String bucketName = dotenv.get("BUCKET_NAME");
    String endpoint = dotenv.get("ENDPOINT");
    String region = dotenv.get("REGION");
    String accessKeyId = dotenv.get("ACCESS_KEY_ID");
    String accessKeySecret = dotenv.get("ACCESS_KEY_SECRET");



    // 填写Bucket名称，例如examplebucket。
// 真实凭据统一从 .env 读取，禁止在源码中硬编码 AccessKey。



    public  OSS getOss(){
        CredentialsProvider credentialsProvider = new DefaultCredentialProvider(accessKeyId, accessKeySecret);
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

    //上传图片
    public  void uploadPicture(InputStream inputStream,String objectName) throws Exception {
        OSS ossClient=getOss();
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


    public  String getUrl(String objectName) {
        OSS ossClient=getOss();
        //用来测试生成get方法的签名url发送给别人使用
        String url=null;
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


}

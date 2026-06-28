package com.example.blog2;

import com.aliyun.oss.*;
import com.aliyun.oss.common.auth.*;
import com.aliyun.oss.common.comm.SignVersion;
import com.aliyun.oss.model.GetObjectRequest;
import com.aliyun.oss.model.PutObjectRequest;
import com.aliyun.oss.model.PutObjectResult;
import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.net.URL;
import java.util.Date;


@SpringBootTest
class OSSTest {

    String bucketName = "zhq-bucket1";  //就是bucket 名字
    String objectName = "bg_11.jpg";  //就是bucket中 文件命名 以后用uuid+后缀重写
    OSS ossClient=null;


    // BeforeEach 每个单元方法执行都执行一次
    //BeforeAll 所有单元方法执行前执行一次
    @BeforeEach
    public void before(){
        System.out.println("my is before");


        // Endpoint以华东1（杭州）为例，其它Region请按实际情况填写。
        String endpoint = "https://oss-cn-beijing.aliyuncs.com";
//        // 从环境变量中获取访问凭证。运行本代码示例之前，请确保已设置环境变量OSS_ACCESS_KEY_ID和OSS_ACCESS_KEY_SECRET。
//        EnvironmentVariableCredentialsProvider credentialsProvider = CredentialsProviderFactory.newEnvironmentVariableCredentialsProvider();

        //使用静态配置（占位符：实际值请通过环境变量注入，不要提交到仓库）
        String accessKeyId = "your-access-key-id";
        String accessKeySecret = "your-access-key-secret";
        CredentialsProvider credentialsProvider = new DefaultCredentialProvider(accessKeyId, accessKeySecret);


        String region = "cn-beijing";

        // 创建OSSClient实例。
        ClientBuilderConfiguration clientBuilderConfiguration = new ClientBuilderConfiguration();
        clientBuilderConfiguration.setSignatureVersion(SignVersion.V4);
        ossClient = OSSClientBuilder.create()
                .endpoint(endpoint)
                .credentialsProvider(credentialsProvider)
                .clientConfiguration(clientBuilderConfiguration)
                .region(region)
                .build();

        System.out.println("start success");
    }

    @Test
    public void testUpload() throws Exception {
        //测试上传照片
        try {
            File file=new File("C:\\Users\\33972\\Pictures\\bg_11.jpg");
            FileInputStream fileInputStream = new FileInputStream(file);

            // 创建PutObjectRequest对象。
            PutObjectRequest putObjectRequest = new PutObjectRequest(bucketName, "test/"+objectName, fileInputStream);

            // 创建PutObject请求。
            PutObjectResult result = ossClient.putObject(putObjectRequest);
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }
    }


    @Test
    void getUrl() {
        //用来测试生成get方法的签名url发送给别人使用
        try {
            objectName="f9682a1d-1876-4b7e-be9f-300386972a22.jpg";
            // 设置签名URL过期时间，单位为毫秒。本示例以设置过期时间为1小时为例。
            Date expiration = new Date(new Date().getTime() + 3600 * 1000L);
            // 生成以GET方法访问的签名URL。本示例没有额外请求头，其他人可以直接通过浏览器访问相关内容。
            URL url = ossClient.generatePresignedUrl(bucketName, objectName, expiration);
            System.out.println(url);
        }  catch (Exception e) {
           e.printStackTrace();
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }
    }

    @Test
    void testDownload(){
        //测试下载文件
        String pathName="C:\\test1\\1.jpg";   //这是下载的路径加名字
        try {
            // 下载Object到本地文件，并保存到指定的本地路径中。如果指定的本地文件存在会覆盖，不存在则新建。
            // 如果未指定本地路径，则下载后的文件默认保存到示例程序所属项目对应本地路径中。
            ossClient.getObject(new GetObjectRequest(bucketName, objectName), new File(pathName));
        } catch(Exception e){
            e.printStackTrace();
        }
        if (ossClient != null) {
                ossClient.shutdown();

        }
    }





    @AfterEach
    public void after(){
        System.out.println("my is after");
    }


}
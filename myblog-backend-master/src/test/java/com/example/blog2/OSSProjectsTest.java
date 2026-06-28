package com.example.blog2;

import com.aliyun.oss.*;
import com.aliyun.oss.common.auth.CredentialsProviderFactory;
import com.aliyun.oss.common.auth.DefaultCredentialProvider;
import com.aliyun.oss.common.auth.EnvironmentVariableCredentialsProvider;
import com.aliyun.oss.common.comm.SignVersion;
import com.aliyun.oss.model.ListObjectsRequest;
import com.aliyun.oss.model.OSSObjectSummary;
import com.aliyun.oss.model.ObjectListing;
import com.aliyun.oss.model.PutObjectRequest;

import org.junit.jupiter.api.AfterEach;
import org.junit.jupiter.api.Assertions;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;

import java.io.ByteArrayInputStream;
import java.io.File;
import java.util.List;

@SpringBootTest
public class OSSProjectsTest {

    private OSS ossClient=null;
    private String bucketName ="zhq-projects";

    String endpoint = "https://oss-cn-beijing.aliyuncs.com";

    @BeforeEach
    void before(){
        System.out.println("before");

        String endpoint = "https://oss-cn-beijing.aliyuncs.com";
//        // 从环境变量中获取访问凭证。运行本代码示例之前，请确保已设置环境变量OSS_ACCESS_KEY_ID和OSS_ACCESS_KEY_SECRET。
//        EnvironmentVariableCredentialsProvider credentialsProvider = CredentialsProviderFactory.newEnvironmentVariableCredentialsProvider();

        //使用静态配置（占位符：实际值请通过环境变量注入，不要提交到仓库）
        String accessKeyId = "your-access-key-id";
        String accessKeySecret = "your-access-key-secret";
        DefaultCredentialProvider credentialsProvider =new DefaultCredentialProvider(accessKeyId, accessKeySecret);

        // 创建OSSClient实例。
        ossClient = new OSSClientBuilder().build(endpoint, credentialsProvider);
    }


    @Test
    void mkdir() throws Exception {
        try{
            PutObjectRequest putObjectRequest=new PutObjectRequest(bucketName,"test/",new  ByteArrayInputStream(new byte[0]));
            ossClient.putObject(putObjectRequest);
        }catch(Exception e){

        }finally {
            if(ossClient!=null){
                ossClient.shutdown();
            }
        }
    }


    @Test
    void listDir() throws Exception {

        try {
            // 设置分隔符为"/"，这样可以得到目录结构
            ListObjectsRequest request = new ListObjectsRequest(bucketName).withDelimiter("/");  // 关键设置：使用分隔符
            ObjectListing objectListing = ossClient.listObjects(request);
            // 获取所有一级目录（公共前缀）
            List<String> directories = objectListing.getCommonPrefixes();
            // 打印一级目录名称
            System.out.println("一级文件夹列表：");
            for (String dir : directories) {
                // 去除末尾的"/"后打印
                String dirName = dir.substring(0, dir.length() - 1);
                System.out.println("\t" + dirName);
            }
            // 可选：验证结果
            Assertions.assertFalse(directories.isEmpty(), "应该至少包含一个文件夹");
        } catch (Exception e) {
            // 测试失败时应明确提示
            Assertions.fail("列举目录时发生异常: " + e.getMessage());
        } finally {
            if (ossClient != null) {
                ossClient.shutdown();
            }
        }
    }



    @AfterEach
    void after(){
        System.out.println("after");
    }
}

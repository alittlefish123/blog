package com.example.blog2.web.admin;

import com.alibaba.fastjson.JSONException;
import com.example.blog2.po.Result;
import com.example.blog2.po.StatusCode;
import com.example.blog2.util.MyOSSUtil;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.util.UUID;

/**
 * @author hikari
 * @version 1.0
 * @date 2021/7/5 21:14
 */
@RestController
@CrossOrigin
public class PictureController {
    @PostMapping(value = "/upload")
    @ResponseBody
    public Result upload(@RequestParam("file") MultipartFile file,String bucketName,String title) {
        if (file.isEmpty()) {
            return new Result(true, StatusCode.ERROR,"上传图片为空",null);
        }
//        JSONObject postData = new JSONObject();
        String fileName = file.getOriginalFilename();//上传的文件名
        String suffixName = fileName.substring(fileName.lastIndexOf("."));//获取后缀
        fileName = UUID.randomUUID() + suffixName;//生成唯一文件名
        String prefix="";
        if(title!=null&&!title.equals("")){
            prefix=title+"/";
        }
        try {
            InputStream inputStream = file.getInputStream();
            //调用封装的阿里云oss上传图片的方法
            MyOSSUtil.uploadPicture(inputStream,prefix+fileName,bucketName);
            String url=MyOSSUtil.getUrl(fileName,bucketName);  //生成的临时连接有效期1小时
            Result result = new Result(true, StatusCode.OK, "上传图片成功", url);
            result.setImageName(fileName);
            return result;
        } catch (IOException | JSONException e) {
            System.out.println(e.toString());
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
        System.out.println("上传失败");
        return new Result(true, StatusCode.ERROR,"上传图片失败",null);
    }


    @RequestMapping("/picServer/getAll")
    public Result getAllPic(){
        return new Result(true,StatusCode.OK,"获取全部图片成功",null);
    }
}

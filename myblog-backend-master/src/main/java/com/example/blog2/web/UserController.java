package com.example.blog2.web;

import com.example.blog2.po.Result;
import com.example.blog2.po.StatusCode;
import com.example.blog2.po.User;
import com.example.blog2.service.UserService;
import com.example.blog2.util.MyOSSUtil;
import com.example.blog2.util.TokenUtil;
import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * @author hikari
 * @version 1.0
 * @date 2021/7/6 15:26
 */
@RestController
@CrossOrigin
public class UserController {

    @Autowired
    private UserService userService;

    @PostMapping(value = "/login")
    public Result login(@RequestBody Map<String, User> para) {
        User u = para.get("user");
        User user = userService.checkUser(u.getUsername(), u.getPassword());
        if (user != null) {
            String token = TokenUtil.sign(user);
            Map<String, Object> info = new HashMap<>();
            user.setLoginProvince(u.getLoginProvince());
            user.setLoginCity(u.getLoginCity());
            user.setLoginLat(u.getLoginLat());
            user.setLoginLng(u.getLoginLng());
            user.setLastLoginTime(new Date());
            User newUser = userService.save(user);
            //保存到服务器的是照片名字，返回去的是阿里云的照片名字
            user.setAvatar(MyOSSUtil.getUrl(user.getAvatar()));
            info.put("user", newUser);
            info.put("token", token);
            return new Result(true, StatusCode.OK, "管理员登录成功", info);
        } else {
            return new Result(true, StatusCode.ERROR, "管理员登录失败", null);
        }
    }

    @PostMapping(value = "/registor")
    public Result post(@RequestBody Map<String, User> para)  {
        User u = para.get("user");
        System.out.println(u);
        if (u != null) {
            User user = userService.save(u);
            //将图片名换为网络访问连接
            user.setAvatar(MyOSSUtil.getUrl(user.getAvatar()));
            String token = TokenUtil.sign(user);
            Map<String, Object> info = new HashMap<>();
            info.put("user", user);
            info.put("token", token);
            return new Result(true, StatusCode.OK, "普通用户登录成功", info);
        } else {
            return new Result(true, StatusCode.ERROR, "普通用户登录失败", null);
        }
    }

    @GetMapping(value = "/users")
    public Result get(){
        List<User> users = userService.listUser();
        return new Result(true, StatusCode.OK, "获取用户列表成功", users);
    }
}

package com.example.blog2.web;

import com.example.blog2.po.Result;
import com.example.blog2.po.StatusCode;
import com.example.blog2.po.Type;
import com.example.blog2.service.TypeService;
import com.example.blog2.util.MyOSSUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.CrossOrigin;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.List;

/**
 * @author hikari
 * @version 1.0
 * @date 2021/7/5 21:10
 */
@RestController
@CrossOrigin
public class TypeShowController {
    @Autowired
    private TypeService typeService;

    @GetMapping("/getTypeList")
    public Result getTypeList() {
        List<Type> types = typeService.listTypeTop(6);
//        types.stream().forEach(item->{
//            item.setPic_url(MyOSSUtil.getUrl(item.getPic_url()));
//        });
        return new Result(true, StatusCode.OK, "获取博客分类成功",types);
    }

    @GetMapping("/getFullTypeList")
    public Result getFullTypeList() {
        return new Result(true, StatusCode.OK, "获取博客全部分类成功",typeService.listType());
    }

}

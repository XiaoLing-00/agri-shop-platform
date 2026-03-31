package com.student.agri.service;

public interface UserService {

    /**
     * 注册普通买家账号，默认角色 ROLE_USER。
     *
     * @return true 注册成功；false 用户名已存在
     */
    boolean registerUser(String username, String rawPassword);
}



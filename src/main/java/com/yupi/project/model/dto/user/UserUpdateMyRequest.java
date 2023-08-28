package com.yupi.project.model.dto.user;

import lombok.Data;

/**
 * @author HuMiao
 * @create 2023-08-28 11:17
 */
@Data
public class UserUpdateMyRequest {

    /**
     * 用户昵称
     */
    private String userName;

    /**
     * 用户头像
     */
    private String userAvatar;

}

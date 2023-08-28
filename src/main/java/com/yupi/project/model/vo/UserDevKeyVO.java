package com.yupi.project.model.vo;

import lombok.Data;

import java.io.Serializable;

/**
 * @author HuMiao
 * @create 2023-08-28 11:11
 */
@Data
public class UserDevKeyVO implements Serializable {

    private static final long serialVersionUID = 6703326011663561616L;

    private String accessKey;
    private String secretKey;
}

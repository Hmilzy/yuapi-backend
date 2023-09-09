-- 创建库
create database if not exists yuapi;

-- 切换库
use yuapi;

DROP TABLE user_interface_info;

-- 用户调用接口关系表
create table if not exists yuapi.`user_interface_info`
(
    `id`              bigint                             not null auto_increment comment '主键' primary key,
    `userId`          bigint                             not null comment '调用用户id',
    `interfaceInfoId` bigint                             not null comment '接口id',
    `totalNum`        int      default 0                 not null comment '总调用次数',
    `leftNum`         int      default 0                 not null comment '剩余调用次数',
    `status`          int      default 0                 not null comment '0-正常 1-禁用',
    `createTime`      datetime default CURRENT_TIMESTAMP not null comment '创建时间',
    `updateTime`      datetime default CURRENT_TIMESTAMP not null on update CURRENT_TIMESTAMP comment '更新时间',
    `isDelete`        tinyint  default 0                 not null comment '是否删除（0-未删，1-已删）'
) comment '用户调用接口关系表';

INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (1, 1, 1, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (2, 1, 2, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (3, 1, 3, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (4, 1, 4, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (5, 1, 5, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (6, 2, 1, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (7, 2, 2, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (8, 2, 3, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (9, 2, 4, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (10, 2, 5, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (11, 3, 1, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (12, 3, 2, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (13, 3, 3, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (14, 3, 4, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (15, 3, 5, 0, 100, 0, '2023-09-09 11:58:13', '2023-09-09 11:58:13', 0);


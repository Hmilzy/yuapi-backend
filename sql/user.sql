-- 创建库
create database if not exists yuapi;

-- 切换库
use yuapi;

DROP TABLE user ;

-- 用户表
create table user
(
    id           bigint auto_increment comment 'id'
        primary key,
    userName     varchar(256)                                                                                           null comment '用户昵称',
    userAccount  varchar(256)                                                                                           not null comment '账号',
    userAvatar   varchar(1024) default 'https://ts1.cn.mm.bing.net/th/id/R-C.cf59fda5c40e09288b8a31b93c43c07c?rik=VDcpjnphp%2bf4Dg&riu=http%3a%2f%2fimg.mp.itc.cn%2fupload%2f20170615%2f1a0ec01465964e9fa986689864e47f3d_th.jpg&ehk=xW0zWjagoXL2EZGCS4miWMewHtdzoXMs7%2f7Y%2bwJkDrE%3d&risl=&pid=ImgRaw&r=0' null comment '用户头像',
    gender       tinyint       default 0                                                                                not null comment '性别',
    userRole     varchar(256)  default 'user'                                                                           not null comment '用户角色：user / admin',
    userPassword varchar(512)                                                                                           not null comment '密码',
    accessKey    varchar(512)                                                                                           not null comment 'accessKey',
    secretKey    varchar(512)                                                                                           not null comment 'secretKey',
    createTime   datetime      default CURRENT_TIMESTAMP                                                                not null comment '创建时间',
    updateTime   datetime      default CURRENT_TIMESTAMP                                                                not null on update CURRENT_TIMESTAMP comment '更新时间',
    isDelete     tinyint       default 0                                                                                not null comment '是否删除',
    constraint uni_userAccount
        unique (userAccount)
)
    comment '用户';


INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (1, '老鱼皮', 'yupi', 'https://yupi.icu/logo.png', 0, 'admin', 'b0dd3697a192885d7c055db46155b26a', 'yupi', 'abcdefgh', '2023-08-16 15:33:29', '2023-08-28 12:52:33', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (2, 'hmilzy', 'hmilzy', 'https://ts1.cn.mm.bing.net/th/id/R-C.cf59fda5c40e09288b8a31b93c43c07c?rik=VDcpjnphp%2bf4Dg&riu=http%3a%2f%2fimg.mp.itc.cn%2fupload%2f20170615%2f1a0ec01465964e9fa986689864e47f3d_th.jpg&ehk=xW0zWjagoXL2EZGCS4miWMewHtdzoXMs7%2f7Y%2bwJkDrE%3d&risl=&pid=ImgRaw&r=0', 0, 'admin', 'a34d3c425b51e96b5e838d52e88cbd4b', '5e7aa23eb8fc4ac2c50a46d944045bef', '20546a37843cf187ae1cf54ae0893aeb', '2023-08-25 14:33:37', '2023-09-09 11:44:28', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (3, 'XiaoChai9775', 'xiaochai', 'https://ts1.cn.mm.bing.net/th/id/R-C.cf59fda5c40e09288b8a31b93c43c07c?rik=VDcpjnphp%2bf4Dg&riu=http%3a%2f%2fimg.mp.itc.cn%2fupload%2f20170615%2f1a0ec01465964e9fa986689864e47f3d_th.jpg&ehk=xW0zWjagoXL2EZGCS4miWMewHtdzoXMs7%2f7Y%2bwJkDrE%3d&risl=&pid=ImgRaw&r=0', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', '7a1eb1f66caddc82b20c5ad41e2f7337', 'c1d0c4caff2fe6d6a664924df239d756', '2023-09-09 11:53:10', '2023-09-09 11:53:10', 0);

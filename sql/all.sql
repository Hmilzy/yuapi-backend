-- 创建库
create database if not exists yuapi;

-- 切换库
use yuapi;

-- 用户表
create table user
(
    id           bigint auto_increment comment 'id'
        primary key,
    userName     varchar(256)                                                                                           null comment '用户昵称',
    userAccount  varchar(256)                                                                                           not null comment '账号',
    userAvatar   varchar(1024) default 'https://tse4-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1' null comment '用户头像',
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

-- 接口信息
create table if not exists yuapi.`interface_info`
(
    `id`             bigint                             not null auto_increment comment '主键' primary key,
    `name`           varchar(256)                       not null comment '名称',
    `description`    varchar(256)                       null comment '描述',
    `url`            varchar(512)                       not null comment '接口地址',
    `requestParams`  text                               null comment '请求参数',
    `requestHeader`  text                               null comment '请求头',
    `responseHeader` text                               null comment '响应头',
    `status`         int      default 0                 not null comment '接口状态（0-关闭，1-开启）',
    `method`         varchar(256)                       not null comment '请求类型',
    `userId`         bigint                             not null comment '创建人',
    `createTime`     datetime default CURRENT_TIMESTAMP not null comment '创建时间',
    `updateTime`     datetime default CURRENT_TIMESTAMP not null on update CURRENT_TIMESTAMP comment '更新时间',
    `isDelete`       tinyint  default 0                 not null comment '是否删除（0-未删，1-已删）'
) comment '接口信息';

insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('许擎宇', '薛聪健', 'www.cary-king.net', '潘博涛', '谭聪健', 0, '石炫明', 9500534531);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('陆弘文', '白志强', 'www.leslee-kuhn.net', '潘懿轩', '马鸿涛', 0, '陈峻熙', 3982575846);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('毛建辉', '罗文', 'www.rosaria-kilback.io', '冯子默', '彭哲瀚', 0, '赵远航', 121776355);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('彭雨泽', '蔡煜祺', 'www.norris-bergstrom.biz', '董思源', '田晓博', 0, '潘擎宇', 740);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('傅志强', '陈梓晨', 'www.jordan-reinger.com', '金志强', '熊锦程', 0, '邓睿渊', 35542559);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('吕黎昕', '孔越彬', 'www.fe-okon.info', '万伟宸', '林昊然', 0, '孟荣轩', 1445);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('夏雪松', '许子骞', 'www.lashawna-legros.co', '蔡昊然', '胡鹏涛', 0, '钟立辉', 34075514);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('严钰轩', '阎志泽', 'www.kay-funk.biz', '莫皓轩', '郭黎昕', 0, '龚天宇', 70956);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('萧嘉懿', '曹熠彤', 'www.margarette-lindgren.biz', '田泽洋', '邓睿渊', 0, '梁志强', 98);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('杜驰', '冯思源', 'www.vashti-auer.org', '黎健柏', '武博文', 0, '李伟宸', 9);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('史金鑫', '蔡鹏涛', 'www.diann-keebler.org', '徐烨霖', '阎建辉', 0, '李烨伟', 125);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('林炫明', '贾旭尧', 'www.dotty-kuvalis.io', '梁雨泽', '龙伟泽', 0, '许智渊', 79998);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('何钰轩', '赖智宸', 'www.andy-adams.net', '崔思淼', '白鸿煊', 0, '邵振家', 7167482751);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('魏志强', '于立诚', 'www.ione-aufderhar.biz', '朱懿轩', '万智渊', 0, '唐昊强', 741098);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('严君浩', '金胤祥', 'www.duane-boyle.org', '雷昊焱', '侯思聪', 0, '郝思', 580514);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('姚皓轩', '金鹏', 'www.lyda-klein.biz', '杜昊强', '邵志泽', 0, '冯鸿涛', 6546);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('廖驰', '沈泽洋', 'www.consuelo-sipes.info', '彭昊然', '邓耀杰', 0, '周彬', 7761037);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('赖智渊', '邓志泽', 'www.emerson-mann.co', '熊明哲', '贺哲瀚', 0, '田鹏', 381422);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('许涛', '陆致远', 'www.vella-ankunding.name', '贾哲瀚', '莫昊焱', 0, '袁越彬', 4218096);
insert into yuapi.`interface_info` (`name`, `description`, `url`, `requestHeader`, `responseHeader`, `status`, `method`,
                                    `userId`)
values ('吕峻熙', '沈鹏飞', 'www.shari-reichel.org', '郭鸿煊', '覃烨霖', 0, '熊黎昕', 493);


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

INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (1, '老鱼皮', 'yupi', 'https://yupi.icu/logo.png', 0, 'admin', 'b0dd3697a192885d7c055db46155b26a', 'yupi', 'abcdefgh', '2023-08-16 15:33:29', '2023-08-28 12:52:33', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (3, 'yupi1', 'yupi1', 'https://tse3-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'b0dd3697a192885d7c055db46155b26a', 'b3a19a2db3ef7d0dc597399c75827491', 'db9ed9bde486c1c56efef37d791cc2a6', '2023-08-17 14:02:54', '2023-08-28 21:37:14', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (4, 'hmilzy', 'hmilzy', 'https://tse3-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', '5e7aa23eb8fc4ac2c50a46d944045bef', '20546a37843cf187ae1cf54ae0893aeb', '2023-08-25 14:33:37', '2023-08-28 21:37:14', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (5, 'hmilzy1', 'hmilzy1', 'https://tse3-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', 'b2a546626a30cfd3ff4b137f9110d15f', '6c2cde5fff1741f1c0938e3eae32b0c8', '2023-08-28 14:07:36', '2023-08-28 18:33:43', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (6, 'hmilzy2', 'hmilzy2', 'https://tse3-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', '461114a573bb158a0fccba6171def27c', '7fe79b87341214495dce02b86159a5e7', '2023-08-28 18:41:14', '2023-08-28 21:39:42', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (7, 'xiaochai-Coder4469', 'humiao', 'https://tse4-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', '22542c282544be0e85bd5a48fc36e899', '66efb4bc56f7e01f70e7ccbbd9ced31c', '2023-08-28 22:47:02', '2023-08-28 22:47:02', 0);
INSERT INTO yuapi.user (id, userName, userAccount, userAvatar, gender, userRole, userPassword, accessKey, secretKey, createTime, updateTime, isDelete) VALUES (8, 'XiaoChai2779', 'wuhu', 'https://tse4-mm.cn.bing.net/th/id/OIF-C.Stwy0sfYQ5heZ1msTu413g?pid=ImgDet&rs=1', 0, 'user', 'a34d3c425b51e96b5e838d52e88cbd4b', '0cf84afc2b7244abb9e08683c2475561', '79554da9fb83891c03db152e92ccefa3', '2023-08-28 22:50:37', '2023-08-28 22:50:37', 0);

INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (1, 'getUserNameByPost', '获取用户名', 'http://localhost:8123/api/name/user', '{"Content-Type":"application/json"}', '{"Content-Type":"application/json"}', 1, 'POST', 1, '2023-08-17 14:06:10', '2023-08-24 00:37:20', 0, '[
{"name":"username","type":"string"}
]');
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (2, '陆弘文', '白志强', 'www.leslee-kuhn.net', '潘懿轩', '马鸿涛', 0, '陈峻熙', 3982575846, '2023-08-15 15:11:16', '2023-08-17 10:47:57', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (3, '毛建辉', '罗文', 'www.rosaria-kilback.io', '冯子默', '彭哲瀚', 0, '赵远航', 121776355, '2023-08-15 15:11:16', '2023-08-17 10:47:56', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (4, '彭雨泽', '蔡煜祺', 'www.norris-bergstrom.biz', '董思源', '田晓博', 0, '潘擎宇', 740, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (5, '傅志强', '陈梓晨', 'www.jordan-reinger.com', '金志强', '熊锦程', 0, '邓睿渊', 35542559, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (6, '吕黎昕', '孔越彬', 'www.fe-okon.info', '万伟宸', '林昊然', 0, '孟荣轩', 1445, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (7, '夏雪松', '许子骞', 'www.lashawna-legros.co', '蔡昊然', '胡鹏涛', 0, '钟立辉', 34075514, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (8, '严钰轩', '阎志泽', 'www.kay-funk.biz', '莫皓轩', '郭黎昕', 0, '龚天宇', 70956, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (9, '萧嘉懿', '曹熠彤', 'www.margarette-lindgren.biz', '田泽洋', '邓睿渊', 0, '梁志强', 98, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (10, '杜驰', '冯思源', 'www.vashti-auer.org', '黎健柏', '武博文', 0, '李伟宸', 9, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (11, '史金鑫', '蔡鹏涛', 'www.diann-keebler.org', '徐烨霖', '阎建辉', 0, '李烨伟', 125, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (12, '林炫明', '贾旭尧', 'www.dotty-kuvalis.io', '梁雨泽', '龙伟泽', 0, '许智渊', 79998, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (13, '何钰轩', '赖智宸', 'www.andy-adams.net', '崔思淼', '白鸿煊', 0, '邵振家', 7167482751, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (14, '魏志强', '于立诚', 'www.ione-aufderhar.biz', '朱懿轩', '万智渊', 0, '唐昊强', 741098, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (15, '严君浩', '金胤祥', 'www.duane-boyle.org', '雷昊焱', '侯思聪', 0, '郝思', 580514, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (16, '姚皓轩', '金鹏', 'www.lyda-klein.biz', '杜昊强', '邵志泽', 0, '冯鸿涛', 6546, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (17, '廖驰', '沈泽洋', 'www.consuelo-sipes.info', '彭昊然', '邓耀杰', 0, '周彬', 7761037, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (18, '赖智渊', '邓志泽', 'www.emerson-mann.co', '熊明哲', '贺哲瀚', 0, '田鹏', 381422, '2023-08-15 15:11:16', '2023-08-15 15:11:16', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (19, '许涛', '陆致远', 'www.vella-ankunding.name', '贾哲瀚', '莫昊焱', 0, '袁越彬', 4218096, '2023-08-15 15:11:17', '2023-08-15 15:11:17', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (20, '吕峻熙', '沈鹏飞', 'www.shari-reichel.org', '郭鸿煊', '覃烨霖', 0, '熊黎昕', 493, '2023-08-15 15:11:17', '2023-08-15 15:11:17', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (22, '鱼皮测试', '测试一次', 'localhost:1234', 'aaa', 'aaa', 0, 'GET', 1, '2023-08-16 13:17:04', '2023-08-16 13:17:04', 0, null);
INSERT INTO yuapi.interface_info (id, name, description, url, requestHeader, responseHeader, status, method, userId, createTime, updateTime, isDelete, requestParams) VALUES (24, '阿里巴巴', '薛聪健', 'www.cary-king.net', '潘博涛', '谭聪健', 0, '石炫明', 9500534531, '2023-08-15 15:11:16', '2023-08-17 14:07:05', 0, null);

INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (1, 1, 1, 5, 5, 0, '2023-08-21 11:14:58', '2023-08-25 10:11:49', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (2, 2, 1, 6, 4, 0, '2023-08-24 08:36:08', '2023-08-24 08:36:08', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (3, 1, 2, 13, 0, 0, '2023-08-24 08:37:26', '2023-08-24 08:37:26', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (4, 2, 2, 13, 0, 0, '2023-08-24 08:37:27', '2023-08-24 08:37:27', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (5, 1, 3, 1, 0, 0, '2023-08-24 08:37:27', '2023-08-24 08:37:27', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (6, 2, 3, 1, 0, 0, '2023-08-24 08:37:27', '2023-08-24 08:37:27', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (7, 1, 4, 23, 0, 0, '2023-08-24 08:37:27', '2023-08-24 08:37:27', 0);
INSERT INTO yuapi.user_interface_info (id, userId, interfaceInfoId, totalNum, leftNum, status, createTime, updateTime, isDelete) VALUES (8, 2, 4, 23, 0, 0, '2023-08-24 08:37:27', '2023-08-24 08:37:27', 0);

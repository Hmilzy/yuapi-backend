-- 创建库
create database if not exists yuapi;

-- 切换库
use yuapi;

DROP TABLE interface_info ;

-- auto-generated definition
create table interface_info
(
    id               bigint auto_increment
        primary key,
    name             varchar(255)                       null comment '接口名称',
    description      varchar(255)                       null comment '接口描述',
    url              varchar(255)                       not null comment '接口地址',
    method           varchar(64)                        not null comment '请求类型',
    requestHeader    text                               null comment '请求头',
    responseHeader   text                               null comment '响应头',
    status           tinyint  default 1                 null comment '接口状态 0 关闭，1启用',
    isDelete         int      default 1                 null comment '逻辑删除 0 删除，1正常',
    createTime       datetime default CURRENT_TIMESTAMP null,
    updateTime       datetime default CURRENT_TIMESTAMP null,
    userId           bigint                             null,
    requestParams    text                               null comment '请求参数',
    sdk              varchar(255)                       null comment '接口对应的SDK类路径',
    parameterExample varchar(255)                       null comment '参数示例'
)
    charset = utf8mb3;

INSERT INTO yuapi.interface_info (id, name, description, url, method, requestHeader, responseHeader, status, isDelete, createTime, updateTime, userId, requestParams, sdk, parameterExample) VALUES (1, 'getName', '获取用户名', 'http://localhost:8123/api/interface/name/user', 'post', '{"Content-Type":"application/json"}', '{"Content-Type":"application/json"}', 1, 0, '2023-07-08 20:00:14', '2023-07-08 20:00:14', 1, '{"name":"name","type":"string"}
', 'com.yupi.yuapiclientsdk.client.NameApiClient', '{"name":"humiao"}');
INSERT INTO yuapi.interface_info (id, name, description, url, method, requestHeader, responseHeader, status, isDelete, createTime, updateTime, userId, requestParams, sdk, parameterExample) VALUES (2, 'getRandomWords', '获取随机文本(毒鸡汤)', 'http://localhost:8123/api/interface/random/words', 'get', null, null, 1, 0, '2023-07-29 20:33:55', '2023-07-29 20:33:55', 1, '', 'com.yupi.yuapiclientsdk.client.RandomApiClient', null);
INSERT INTO yuapi.interface_info (id, name, description, url, method, requestHeader, responseHeader, status, isDelete, createTime, updateTime, userId, requestParams, sdk, parameterExample) VALUES (3, 'getRandomImageUrl', '随机动漫图片地址', 'http://localhost:8123/api/interface/random/image', 'post', null, null, 1, 0, '2023-07-29 21:51:08', '2023-07-29 21:51:08', 1, null, 'com.yupi.yuapiclientsdk.client.RandomApiClient', null);
INSERT INTO yuapi.interface_info (id, name, description, url, method, requestHeader, responseHeader, status, isDelete, createTime, updateTime, userId, requestParams, sdk, parameterExample) VALUES (4, 'getDayWallpaperUrl', '每日壁纸URL', 'http://localhost:8123/api/interface/day/wallpaper', 'post', null, null, 1, 0, '2023-07-29 22:20:10', '2023-07-29 22:20:10', 1, null, 'com.yupi.yuapiclientsdk.client.DayApiClient', null);
INSERT INTO yuapi.interface_info (id, name, description, url, method, requestHeader, responseHeader, status, isDelete, createTime, updateTime, userId, requestParams, sdk, parameterExample) VALUES (5, 'getQQUserAvatar', '根据QQ号获取头像', 'http://localhost:8123/api/interface/QQ/userAvatar', 'post', '{"Content-Type":"application/json"}', '{"Content-Type":"application/json"}', 1, 0, '2023-09-09 09:41:39', '2023-09-09 09:41:39', 1, '
{"name":"qq","type":"string"}
', 'com.yupi.yuapiclientsdk.client.QQApiClient', '{"qq":"1107766252"}');

use blog;
create table hibernate_sequence
(
    next_val bigint null
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_blog
(
    id              bigint auto_increment
        primary key,
    appreciation    bigint       null comment '用户打赏数量',
    commentabled    bit          not null comment '是否允许评论',
    content         mediumtext   null comment '博客正文内容',
    create_time     datetime(6)  null comment '创建时间',
    description     varchar(255) null comment '博客摘要',
    first_picture   varchar(255) null comment '博客首图名',
    flag            varchar(255) null comment '博客标志（如：原创、转载、翻译等）',
    published       bit          null comment '是否发布',
    recommend       bit          null comment '是否推荐',
    share_statement bit          null comment '是否开启版权声明',
    title           varchar(255) null comment '博客标题',
    update_time     datetime(6)  null comment '最后更新时间',
    views           int          null comment '阅读量/浏览次数',
    type_id         bigint       null comment '博客分类ID',
    user_id         bigint       null comment '作者ID'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create index FK292449gwg5yf7ocdlmswv9w4j
    on t_blog (type_id);

create index FK8ky5rrsxh01nkhctmo7d48p82
    on t_blog (user_id);

create table t_blog_tags
(
    blogs_id bigint not null,
    tags_id  bigint not null
)
    charset = utf8mb4
    row_format = DYNAMIC;

create index FK5feau0gb4lq47fdb03uboswm8
    on t_blog_tags (tags_id);

create index FKh4pacwjwofrugxa9hpwaxg6mr
    on t_blog_tags (blogs_id);

create table t_comment
(
    user_id           bigint       null comment '用户id',
    id                bigint auto_increment
        primary key,
    avatar            varchar(255) null comment '头像图片名',
    create_time       datetime(6)  null comment '创建时间',
    email             varchar(255) null comment '邮箱',
    nickname          varchar(255) null comment '昵称',
    blog_id           bigint       null comment '博客id',
    parent_comment_id bigint       null comment '父级id',
    admin_comment     bit          not null comment '管理员评论',
    content           varchar(255) null comment '内容'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create index FK4jj284r3pb7japogvo6h72q95
    on t_comment (parent_comment_id);

create index FKke3uogd04j4jx316m1p51e05u
    on t_comment (blog_id);

create index id
    on t_comment (id);

create table t_message
(
    id          bigint auto_increment
        primary key,
    nickname    varchar(255) charset utf8 null comment '昵称',
    avatar      varchar(255)              null comment '头像链接',
    content     varchar(255)              null comment '内容',
    create_time datetime                  null comment '创建时间',
    user_id     bigint                    null comment '用户id'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_project
(
    title   varchar(255) charset utf8 default '' null comment '项目名',
    content varchar(255) charset utf8            null comment '描述',
    techs   varchar(255) charset utf8            null comment '使用技术',
    pic_url varchar(255) charset utf8            null comment '图片名',
    url     varchar(255) charset utf8            null comment '跳转地址',
    id      bigint auto_increment
        primary key,
    type    int                                  null comment '项目类型'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_tag
(
    id   bigint auto_increment
        primary key,
    name varchar(255) null comment '标签名'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_type
(
    id      bigint auto_increment
        primary key,
    name    varchar(255)                  null comment '类名',
    color   varchar(255) collate utf8_bin null comment '颜色',
    pic_url varchar(255) collate utf8_bin null comment '图片名'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_user
(
    id              bigint auto_increment
        primary key,
    avatar          varchar(255)              null comment '头像名',
    create_time     datetime(6)               null comment '创建时间',
    email           varchar(255)              null comment '邮箱',
    nickname        varchar(255)              null comment '昵称',
    password        varchar(255)              null comment '加密后的密码',
    type            varchar(1) charset utf8   null comment '角色',
    update_time     datetime(6)               null comment '最后更新时间',
    username        varchar(255)              null comment '用户名',
    last_login_time datetime                  null comment '最后登录时间',
    login_province  varchar(255) charset utf8 null comment '登录省份',
    login_city      varchar(255)              null comment '登录城市',
    login_lat       double                    null comment '登录经度',
    login_lng       double                    null comment '登录纬度'
)
    charset = utf8mb4
    row_format = DYNAMIC;

create table t_essay
(
    id          bigint auto_increment
        primary key,
    title       varchar(255) collate utf8_bin null comment '标题',
    content     mediumtext charset utf8       null comment '内容',
    image       varchar(255) charset utf8     null comment '图片名称',
    create_time datetime                      null comment '创建时间',
    praise      bigint                        null comment '上一级',
    color       varchar(255) charset utf8     null comment '颜色',
    user_id     bigint                        null comment '新加的用户id',
    constraint t_essay_t_user_id_fk
        foreign key (user_id) references t_user (id)
)
    charset = utf8mb4
    row_format = DYNAMIC;



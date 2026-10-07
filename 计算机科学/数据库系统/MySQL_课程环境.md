# MySQL 课程环境

## DBeaver 连接

```text
主机：127.0.0.1
端口：3306
数据库：course_lab
用户名：student
密码：本机配置，未上传
```

## 管理员账户

```text
用户名：root
密码：本机配置，未上传
```

日常实验使用 `student`；创建用户、修改权限等管理操作使用 `root`。

## 启动数据库

正常情况下，MySQL 会在登录 Windows 后自动启动。如果 DBeaver 提示 `Connection refused`，双击同目录下的 `start-mysql.cmd`，并保持弹出的窗口开启。

MySQL 数据与配置仍保存在：

```text
%USERPROFILE%\mysql-course
```

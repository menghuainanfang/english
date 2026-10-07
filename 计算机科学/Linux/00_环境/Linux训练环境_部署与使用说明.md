# Linux训练环境：部署与使用说明

部署日期：2026-10-05

## 环境

- 发行版：Ubuntu-24.04，WSL2，Ubuntu 24.04.5 LTS。
- 普通账户：study；账户属于sudo组，密码由本人在终端设置。
- 系统文件：D:/WSL/Ubuntu-Study/ext4.vhdx。
- Linux工作目录：/home/study/projects。
- 学习仓库：/home/study/projects/computational-learning。
- Windows查看Linux文件：\\wsl.localhost\Ubuntu-24.04\home\study\projects。
- 学习档案仍保存在D:/桌面/学习交互文档库。

## 启动

双击 D:/桌面/学习交互文档库/计算机科学/Linux/启动Linux.cmd，或在Windows终端输入：

```powershell
wsl -d Ubuntu-24.04 -u study --cd /home/study/projects
```

设置账户密码时双击 D:/桌面/学习交互文档库/计算机科学/Linux/00_环境/设置Linux密码.cmd。在终端输入两次密码，输入过程中不显示字符。密码不保存在学习文档中。

## 训练工具

- C/C++：GCC/G++、Make、GDB。
- 版本控制：Git；已沿用Windows的Git作者设置。
- Python：Python 3.12、pip、venv。
- Linux：man、nano、tmux、SSH客户端、strace。
- 网络：ip、ss、ping、dig、nc、curl、tcpdump。

Python项目采用项目级虚拟环境：

```bash
python3 -m venv .venv
source .venv/bin/activate
python -m pip install <实际需要的包>
deactivate
```

C程序的基本编译命令：

```bash
gcc -std=c17 -Wall -Wextra -g main.c -o main
./main
gdb ./main
```

## 仓库使用

Linux副本用于Linux实验。Windows已有副本继续保留。切换副本前先提交当前实际修改，另一副本通过Git获取提交；未提交文件不会自动同步。远程推送需要另外完成GitHub身份验证，目前已验证公开仓库读取和克隆。

```bash
cd ~/projects/computational-learning
git status
git diff
```

## 实际验证结果

已通过：C编译运行、fork/pipe/wait、GDB断点、strace进程跟踪、本地TCP通信、Python虚拟环境、本地回环抓包、Ubuntu软件源访问、GitHub HTTPS访问及仓库克隆。

验证程序：D:/桌面/学习交互文档库/计算机科学/Linux/00_环境/verify_environment.py。
Linux结果与样例：/home/study/training-environment/。

## 资源设置

C:/Users/10251/.wslconfig 已配置8GB内存上限、6个逻辑处理器、2GB交换空间，交换文件位于D:/WSL。已重启并确认资源设置生效：6个逻辑处理器、约8GB内存、2GB交换空间。今后修改配置需完全关闭WSL；关闭前先保存任务：

```powershell
wsl --shutdown
```

## 使用边界

- study密码已设置，账户属于sudo组；已核对sudo授权，默认登录账户为study。执行sudo时在终端输入本人密码。
- Windows本地代理尚未映射到WSL；当前软件源和GitHub直连已通过。后续确有访问问题时再配置。
- WSL虚拟磁盘显示的容量上限不等于D盘实际剩余空间。部署完成时虚拟磁盘文件约2.23GiB，后续按实际写入增长。
- 原生Ubuntu、Windows科研环境和磁盘分区保留原状。

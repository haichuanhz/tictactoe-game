# 🚀 一键Docker部署使用指南

## 快速开始

### Windows 用户

#### 方法一：一键部署（推荐）
```cmd
# 双击运行或命令行执行
deploy.bat
```

#### 方法二：测试后部署
```cmd
# 1. 先测试环境
test-docker.bat

# 2. 确认无误后部署
deploy.bat
```

### Linux/macOS 用户

```bash
# 添加执行权限（首次使用）
chmod +x deploy.sh

# 一键部署
./deploy.sh
```

## 脚本说明

### 🛠️ 核心部署文件

| 文件 | 用途 | 平台 |
|------|------|------|
| `deploy.bat` | Windows 一键部署脚本 | Windows |
| `deploy.sh` | Linux/macOS 一键部署脚本 | Linux/macOS |
| `test-docker.bat` | Docker 环境测试脚本 | Windows |
| `stop-docker.bat` | 停止和清理脚本 | Windows |

### 📝 配置文件

| 文件 | 用途 |
|------|------|
| `Dockerfile` | Docker 镜像构建配置 |
| `docker-compose.yml` | Docker Compose 服务配置 |
| `nginx.conf` | Nginx 服务器配置 |
| `.dockerignore` | Docker 构建忽略文件 |

## 部署流程

### 自动化流程（deploy.bat/deploy.sh）

1. **环境检查**
   - 检查 Docker 是否安装
   - 检查 Docker 服务是否运行
   - 验证 Docker Compose 可用性

2. **清理现有部署**
   - 停止现有容器
   - 可选择删除旧镜像

3. **构建和部署**
   - 构建 Docker 镜像
   - 启动服务容器
   - 验证部署状态

4. **访问确认**
   - 显示访问地址
   - 可选择自动打开浏览器

### 手动流程

```bash
# 1. 测试环境（Windows）
test-docker.bat

# 2. 构建镜像
docker-compose build

# 3. 启动服务
docker-compose up -d

# 4. 检查状态
docker-compose ps

# 5. 访问应用
# http://localhost:8080
```

## 管理操作

### 查看状态
```bash
docker-compose ps
```

### 查看日志
```bash
# 查看所有日志
docker-compose logs

# 实时跟踪日志
docker-compose logs -f

# 查看特定服务日志
docker-compose logs jinggame
```

### 重启服务
```bash
# 重启所有服务
docker-compose restart

# 重启特定服务
docker-compose restart jinggame
```

### 停止服务
```bash
# 停止服务（保留容器）
docker-compose stop

# 停止并删除容器
docker-compose down

# 完全清理（删除镜像）
docker-compose down --rmi all
```

### 更新部署
```bash
# 1. 拉取最新代码
git pull

# 2. 重新构建并部署
docker-compose up -d --build
```

## 故障排除

### 常见问题

#### 1. 端口冲突
```bash
# 检查端口占用
netstat -ano | findstr :8080  # Windows
lsof -i :8080                 # Linux/macOS

# 解决方案：
# A. 停止占用进程
# B. 修改 docker-compose.yml 中的端口映射
```

#### 2. Docker 未启动
```bash
# Windows: 启动 Docker Desktop
# Linux: sudo systemctl start docker
# macOS: 启动 Docker Desktop 应用
```

#### 3. 权限问题（Linux）
```bash
# 将用户添加到 docker 组
sudo usermod -aG docker $USER
# 重新登录
```

#### 4. 构建失败
```bash
# 清理缓存后重建
docker system prune -a
docker-compose build --no-cache
```

### 调试命令

```bash
# 进入容器调试
docker exec -it jinggame-app /bin/sh

# 查看容器资源使用
docker stats

# 查看详细信息
docker inspect jinggame-app

# 查看网络信息
docker network ls
docker network inspect jinggame_jinggame-network
```

## 自定义配置

### 修改端口
编辑 `docker-compose.yml`:
```yaml
ports:
  - "8888:80"  # 修改为你想要的端口
```

### 修改 Nginx 配置
编辑 `nginx.conf` 文件，然后重新构建：
```bash
docker-compose up -d --build
```

### 添加 SSL 支持
1. 将 SSL 证书放在项目目录
2. 修改 `nginx.conf` 添加 SSL 配置
3. 更新 `docker-compose.yml` 添加证书挂载

## 生产环境建议

### 安全配置
- 使用非 root 用户运行
- 配置防火墙规则
- 定期更新 Docker 镜像
- 使用 SSL/TLS 加密

### 性能优化
- 启用 Gzip 压缩（已配置）
- 配置静态文件缓存（已配置）
- 使用 CDN 分发静态资源
- 配置负载均衡（多实例）

### 监控和日志
- 配置日志轮转
- 设置健康检查
- 监控容器资源使用
- 备份重要数据

## 总结

通过这套 Docker 部署方案，你可以：

✅ **一键部署** - 无需复杂配置  
✅ **跨平台支持** - Windows、Linux、macOS  
✅ **生产就绪** - Nginx + 性能优化  
✅ **易于管理** - 丰富的管理脚本  
✅ **故障排除** - 详细的调试指南  

开始使用吧！🎮
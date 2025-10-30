# 🐳 Docker 部署指南

## 快速开始

### Windows 用户
```bash
# 双击运行或在命令行执行
deploy.bat
```

### Linux/macOS 用户
```bash
# 在终端中执行
chmod +x deploy.sh
./deploy.sh
```

## 手动部署步骤

### 1. 前置要求

- Docker Desktop (Windows/macOS) 或 Docker Engine (Linux)
- Docker Compose

#### Windows 安装 Docker Desktop
1. 下载 [Docker Desktop](https://www.docker.com/products/docker-desktop)
2. 安装并启动 Docker Desktop
3. 确保 WSL 2 已启用

#### Linux 安装 Docker
```bash
# Ubuntu/Debian
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER

# 安装 Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
```

#### macOS 安装 Docker Desktop
1. 下载 [Docker Desktop for Mac](https://www.docker.com/products/docker-desktop)
2. 安装并启动应用

### 2. 部署应用

#### 使用一键脚本（推荐）
```bash
# Windows
deploy.bat

# Linux/macOS
./deploy.sh
```

#### 手动部署
```bash
# 1. 克隆或下载项目
git clone <项目地址>
cd jinggame

# 2. 构建镜像
docker-compose build

# 3. 启动服务
docker-compose up -d

# 4. 访问应用
# 浏览器打开: http://localhost:8080
```

## Docker 配置说明

### 目录结构
```
jinggame/
├── Dockerfile              # Docker 镜像构建文件
├── docker-compose.yml      # Docker Compose 配置
├── nginx.conf              # Nginx 服务器配置
├── .dockerignore           # Docker 忽略文件
├── deploy.bat              # Windows 部署脚本
├── deploy.sh               # Linux/macOS 部署脚本
└── ...                     # 游戏文件
```

### 端口配置
- **容器内部**: 80 (Nginx)
- **主机映射**: 8080
- **访问地址**: http://localhost:8080

### 自定义端口
如需修改端口，编辑 `docker-compose.yml`:
```yaml
ports:
  - "自定义端口:80"
```

## 管理命令

### 容器管理
```bash
# 查看容器状态
docker-compose ps

# 查看日志
docker-compose logs -f jinggame

# 重启容器
docker-compose restart

# 停止服务
docker-compose down

# 完全清理（删除镜像）
docker-compose down --rmi all
```

### 容器操作
```bash
# 进入容器
docker exec -it jinggame-app /bin/sh

# 查看容器资源使用
docker stats jinggame-app

# 复制文件到容器
docker cp 文件路径 jinggame-app:/usr/share/nginx/html/
```

## 生产环境配置

### 环境变量
```yaml
# docker-compose.yml
environment:
  - NGINX_HOST=your-domain.com
  - NGINX_PORT=80
```

### SSL/HTTPS 配置
```yaml
# 添加 SSL 证书挂载
volumes:
  - ./ssl:/etc/nginx/ssl
  - ./nginx-ssl.conf:/etc/nginx/conf.d/default.conf
```

### 反向代理（Nginx）
```nginx
# 外部 Nginx 配置
server {
    listen 80;
    server_name your-domain.com;
    
    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

## 故障排除

### 常见问题

#### 1. 端口被占用
```bash
# 查看端口占用
netstat -ano | findstr :8080  # Windows
lsof -i :8080                 # Linux/macOS

# 修改端口或停止占用进程
```

#### 2. Docker 服务未启动
```bash
# Windows: 启动 Docker Desktop
# Linux: 
sudo systemctl start docker

# macOS: 启动 Docker Desktop 应用
```

#### 3. 权限问题 (Linux)
```bash
# 将用户添加到 docker 组
sudo usermod -aG docker $USER
# 重新登录或重启
```

#### 4. 构建失败
```bash
# 清理 Docker 缓存
docker system prune -a

# 重新构建
docker-compose build --no-cache
```

### 日志查看
```bash
# 查看应用日志
docker-compose logs jinggame

# 查看 Nginx 访问日志
docker exec jinggame-app tail -f /var/log/nginx/access.log

# 查看 Nginx 错误日志
docker exec jinggame-app tail -f /var/log/nginx/error.log
```

## 性能优化

### 镜像优化
- 使用多阶段构建
- 最小化镜像层数
- 使用 Alpine Linux 基础镜像

### 缓存配置
- 静态资源长期缓存
- HTML 文件禁用缓存
- 启用 Gzip 压缩

### 资源限制
```yaml
# docker-compose.yml
deploy:
  resources:
    limits:
      cpus: '0.5'
      memory: 256M
    reservations:
      cpus: '0.25'
      memory: 128M
```

## 监控和日志

### 健康检查
```dockerfile
# Dockerfile 添加
HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD curl -f http://localhost/ || exit 1
```

### 日志轮转
```yaml
# docker-compose.yml
logging:
  driver: "json-file"
  options:
    max-size: "10m"
    max-file: "3"
```

## 备份和恢复

### 备份容器
```bash
# 导出镜像
docker save jinggame-jinggame > jinggame-backup.tar

# 备份数据卷（如有）
docker run --rm -v jinggame_data:/data -v $(pwd):/backup alpine tar czf /backup/data-backup.tar.gz -C /data .
```

### 恢复容器
```bash
# 导入镜像
docker load < jinggame-backup.tar

# 恢复数据卷
docker run --rm -v jinggame_data:/data -v $(pwd):/backup alpine tar xzf /backup/data-backup.tar.gz -C /data
```
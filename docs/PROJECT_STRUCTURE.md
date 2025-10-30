# 📁 项目结构说明

本文档详细说明了井字棋游戏项目的目录结构和文件组织方式。

## 🏗️ 整体架构

项目采用模块化的目录结构，将不同功能的文件分类组织，便于维护和扩展。

```
jinggame/                           # 项目根目录
├── 📄 index.html                   # 🌐 主游戏页面
├── 🚀 start.bat                    # 🪟 Windows 快速启动脚本
├── 🚀 start.sh                     # 🐧 Linux/macOS 快速启动脚本
├── 📖 README.md                    # 📚 项目说明文档
│
├── 📁 src/                         # 💻 源代码目录
│   ├── 📁 css/                     # 🎨 样式文件目录
│   │   └── style.css               # 主样式文件
│   └── 📁 js/                      # ⚡ JavaScript 目录
│       └── script.js               # 游戏逻辑 + 音效系统
│
├── 📁 docker/                      # 🐳 Docker 配置目录
│   ├── Dockerfile                  # Docker 镜像构建文件
│   ├── docker-compose.yml          # Docker Compose 配置
│   ├── nginx.conf                  # Nginx 服务器配置
│   └── .dockerignore               # Docker 构建忽略文件
│
├── 📁 scripts/                     # 🔧 部署和管理脚本目录
│   ├── deploy.bat                  # Windows Docker 部署脚本
│   ├── deploy.sh                   # Linux/macOS Docker 部署脚本
│   ├── stop-docker.bat             # Windows Docker 停止脚本
│   ├── test-docker.bat             # Windows Docker 测试脚本
│   └── quick-deploy.sh             # 跨平台快速部署脚本
│
├── 📁 docs/                        # 📚 文档目录
│   ├── DOCKER_DEPLOY.md            # Docker 部署详细文档
│   ├── DEPLOY_GUIDE.md             # 一键部署使用指南
│   ├── MOBILE_FIX.md               # 移动端触摸问题修复说明
│   ├── PROJECT_STRUCTURE.md        # 项目结构说明文档
│   └── 无限模式使用指南.md           # 无限模式功能说明
│
├── 📁 tests/                       # 🧪 测试文件目录
│   ├── test-audio.html             # 音效测试页面
│   └── mobile-test.html            # 移动端测试页面
│
└── 📁 sounds/                      # 🔊 音效相关目录
    └── README.md                   # 音效系统说明
```

## 📂 目录详细说明

### 🌐 根目录文件

| 文件 | 用途 | 说明 |
|------|------|------|
| `index.html` | 主游戏页面 | 游戏的入口文件，包含完整的 HTML 结构 |
| `start.bat` | Windows 启动脚本 | 提供图形化菜单，支持本地运行和 Docker 部署 |
| `start.sh` | Linux/macOS 启动脚本 | 跨平台启动脚本，功能同 Windows 版本 |
| `README.md` | 项目说明 | 项目概述、功能介绍、使用方法 |

### 💻 src/ - 源代码目录

#### 🎨 src/css/
存放所有样式文件，目前包含：
- `style.css` - 主样式文件，包含游戏界面的所有样式定义

#### ⚡ src/js/
存放所有 JavaScript 文件，目前包含：
- `script.js` - 核心游戏逻辑文件，包含：
  - 游戏类定义 (TicTacToe)
  - AI 算法 (Minimax)
  - 音效系统 (Web Audio API)
  - 无限模式功能
  - 事件处理和用户交互

### 🐳 docker/ - Docker 配置目录

| 文件 | 用途 | 说明 |
|------|------|------|
| `Dockerfile` | 镜像构建 | 基于 Nginx Alpine 的轻量级镜像配置 |
| `docker-compose.yml` | 服务编排 | Docker Compose 配置，端口映射 8080:80 |
| `nginx.conf` | Web 服务器配置 | 优化的 Nginx 配置，包含 Gzip、缓存等 |
| `.dockerignore` | 构建忽略 | 指定构建时忽略的文件和目录 |

### 🔧 scripts/ - 脚本目录

#### Windows 脚本
- `deploy.bat` - 完整的 Docker 部署脚本，包含环境检查、构建、启动
- `stop-docker.bat` - Docker 服务停止和清理脚本
- `test-docker.bat` - Docker 环境测试脚本

#### Linux/macOS 脚本
- `deploy.sh` - Linux/macOS Docker 部署脚本
- `quick-deploy.sh` - 跨平台快速部署脚本

### 📚 docs/ - 文档目录

| 文件 | 内容 | 读者对象 |
|------|------|----------|
| `DOCKER_DEPLOY.md` | Docker 部署详细文档 | 运维人员、开发者 |
| `DEPLOY_GUIDE.md` | 一键部署使用指南 | 普通用户、新手 |
| `无限模式使用指南.md` | 无限模式功能说明 | 游戏用户 |

### 🧪 tests/ - 测试目录

- `test-audio.html` - 音效测试页面，用于测试 Web Audio API 音效功能

### 🔊 sounds/ - 音效目录

- `README.md` - 音效系统技术说明，解释 Web Audio API 的使用

## 🎯 设计原则

### 1. **模块化分离**
- 按功能模块组织文件
- 源码、配置、文档、脚本分离
- 便于维护和扩展

### 2. **平台兼容性**
- 提供 Windows 和 Linux/macOS 双平台脚本
- 使用跨平台的技术栈
- 统一的目录结构

### 3. **用户友好**
- 提供图形化启动脚本
- 详细的文档说明
- 一键部署功能

### 4. **开发友好**
- 清晰的目录结构
- 标准的文件命名
- 完整的注释和文档

## 🔄 文件依赖关系

```
index.html
├── src/css/style.css           # 样式依赖
├── src/js/script.js            # 逻辑依赖
└── tests/test-audio.html       # 测试页面链接

Docker 部署
├── docker/Dockerfile           # 构建配置
├── docker/docker-compose.yml   # 服务配置
├── docker/nginx.conf           # 服务器配置
└── scripts/deploy.*            # 部署脚本

文档系统
├── README.md                   # 主文档
├── docs/DOCKER_DEPLOY.md       # 部署文档
├── docs/DEPLOY_GUIDE.md        # 使用指南
└── docs/无限模式使用指南.md      # 功能说明
```

## 📈 扩展建议

### 添加新功能时的目录规划

1. **新的 CSS 模块** → `src/css/`
2. **新的 JS 模块** → `src/js/`
3. **新的测试页面** → `tests/`
4. **新的文档** → `docs/`
5. **新的部署脚本** → `scripts/`

### 建议的扩展结构

```
src/
├── css/
│   ├── style.css               # 主样式
│   ├── themes/                 # 主题样式
│   └── components/             # 组件样式
├── js/
│   ├── script.js               # 主逻辑
│   ├── modules/                # 功能模块
│   └── utils/                  # 工具函数
└── assets/                     # 静态资源
    ├── images/                 # 图片
    └── fonts/                  # 字体
```

## 🛠️ 维护建议

### 定期检查
- 确保所有路径引用正确
- 验证脚本的可执行性
- 更新文档内容

### 版本控制
- 使用 Git 管理代码版本
- 为重要更新打标签
- 维护 CHANGELOG

### 备份策略
- 定期备份重要配置文件
- 保存稳定版本的快照
- 记录重要的配置变更

这个结构化的目录组织使得项目更加专业、易维护，符合现代 Web 开发的最佳实践。🎉
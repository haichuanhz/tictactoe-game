# 使用轻量级的Nginx Alpine镜像
FROM nginx:alpine

# 设置工作目录
WORKDIR /usr/share/nginx/html

# 删除默认的nginx页面
RUN rm -rf /usr/share/nginx/html/*

# 复制游戏文件到容器
COPY . /usr/share/nginx/html/

# 创建自定义nginx配置
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf

# 暴露80端口
EXPOSE 80

# 启动nginx
CMD ["nginx", "-g", "daemon off;"]
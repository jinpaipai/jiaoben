#!/bin/bash
echo "========== $(date '+%Y-%m-%d %H:%M:%S') 开始更新 =========="


# 定义需要更新的 Docker 项目目录
PROJECTS=(
    "/opt/syncthing-relay"
    "/opt/sub-store"
    "/opt/Komari-Panel"
    "/opt/vault-data"
    "/opt/2fauth"
    "/opt/Rewards"
    "/opt/teamspeak"
    "/opt/music"
    "/opt/ms365"
    "/opt/rustdesk"
    "/opt/rewards-dashboard"
    "/opt/github"
    "/opt/ql"
    "/opt/hermes"
    "/opt/speedtest"
    "/opt/srs"
    "/opt/videogametrackarr"
)

# 遍历更新
for DIR in "${PROJECTS[@]}"; do

    # 目录不存在，直接跳过
    if [ ! -d "$DIR" ]; then
        continue
    fi

    # 检查 Docker Compose 配置文件
    if [ ! -f "$DIR/compose.yaml" ] &&
       [ ! -f "$DIR/compose.yml" ] &&
       [ ! -f "$DIR/docker-compose.yml" ] &&
       [ ! -f "$DIR/docker-compose.yaml" ]; then
        continue
    fi

    # 更新容器，失败也继续执行其他项目
    (
        cd "$DIR" || exit
        docker compose pull &&
        docker compose up -d
    )

done

# 清理无用镜像
docker image prune -f
echo "========== $(date '+%Y-%m-%d %H:%M:%S') 更新完成 =========="

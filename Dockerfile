FROM node:24-bookworm-slim
WORKDIR /app
COPY doubao-server.cjs ./
COPY ["outputs/校园同行 Campus Together 竞赛原型.html", "./outputs/"]
USER node
EXPOSE 8080
CMD ["node", "doubao-server.cjs"]

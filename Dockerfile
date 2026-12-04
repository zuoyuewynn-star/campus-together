FROM node:24-bookworm-slim
WORKDIR /app
RUN npm install --no-save --omit=dev pg@8
COPY doubao-server.cjs ./
COPY assets/photo-detection/ ./assets/photo-detection/
COPY ["outputs/校园同行 Campus Together 竞赛原型.html", "./outputs/"]
COPY ["outputs/校园全景接入测试.html", "./outputs/"]
USER node
EXPOSE 8080
CMD ["node", "doubao-server.cjs"]

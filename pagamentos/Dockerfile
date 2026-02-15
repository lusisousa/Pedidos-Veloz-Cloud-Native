# Multi-stage Dockerfile
FROM node:20-alpine
WORKDIR /app
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
USER appuser
EXPOSE 3000
CMD ["node", "-e", "require('http').createServer((req,res)=>res.end('OK')).listen(3000)"]
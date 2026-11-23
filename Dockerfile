FROM alpine:edge
RUN apk add --no-cache sing-box ca-certificates
COPY start.sh /start.sh
RUN chmod +x /start.sh
EXPOSE 8080
CMD ["/start.sh"]

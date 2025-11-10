FROM golang:1.25-alpine

WORKDIR /app

RUN go mod init zatsu_cf_tunnel && go mod tidy
COPY main.go ./
RUN go get github.com/pocketbase/pocketbase@v0.32.0

VOLUME [ "/app/pb_data" ]

CMD [ "go", "run", "main.go", "serve", "--http", "0.0.0.0:8785", "--dir", "/app/pb_data" ]

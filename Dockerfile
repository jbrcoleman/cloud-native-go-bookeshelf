FROM golang:alpine

WORKDIR /bookshelf
COPY go.mod go.sum ./
RUN go mod download

COPY . .

RUN go build -o ./bin/api ./cmd/api \
    && go build -o ./bin/migrate ./cmd/migrate

CMD ["/bookshelf/bin/api"]
EXPOSE 8080
FROM golang:1.26 AS build
# Let Go download the version set in go.mod when it is newer than this image.
ENV GOTOOLCHAIN=auto
ADD . /go/src/github.com/skpr/lambda-eks-event-cloudwatch
WORKDIR /go/src/github.com/skpr/lambda-eks-event-cloudwatch
RUN go fmt ./...
RUN go test ./...
RUN go build -tags lambda.norpc -o main main.go

FROM public.ecr.aws/lambda/provided:al2023
COPY --from=build /go/src/github.com/skpr/lambda-eks-event-cloudwatch/main ./main
ENTRYPOINT [ "./main" ]

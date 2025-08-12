APP_NAME := app
VERSION := latest
DOCKER_REGISTRY := registry.gitlab.com/andreysvirid_group1/andreysvirid_project1
#IMAGE_TAG := $(DOCKER_REGISTRY)/$(APP_NAME):$(VERSION)
IMAGE_TAG := $(APP_NAME):$(VERSION)


BIN_DIR := bin
SRC_FILE := main.go

PLATFORMS := linux_amd64 linux_arm64 darwin_amd64 windows_amd64

.PHONY: all $(PLATFORMS) image clean

all: $(PLATFORMS)

linux_amd64:
	GOOS=linux GOARCH=amd64 go build -o $(BIN_DIR)/$(APP_NAME)-linux $(SRC_FILE)

linux_arm64:
	GOOS=linux GOARCH=arm64 go build -o $(BIN_DIR)/$(APP_NAME)-arm64 $(SRC_FILE)

darwin_amd64:
	GOOS=darwin GOARCH=amd64 go build -o $(BIN_DIR)/$(APP_NAME)-darwin $(SRC_FILE)

windows_amd64:
	GOOS=windows GOARCH=amd64 go build -o $(BIN_DIR)/$(APP_NAME)-windows.exe $(SRC_FILE)

image:
	# Приклад для Linux amd64
	docker build \
		--platform linux/amd64 \
		--build-arg APP_BINARY=$(BIN_DIR)/$(APP_NAME)-linux \
		-t $(IMAGE_TAG) .

clean:
	rm -rf $(BIN_DIR)
	docker rmi $(IMAGE_TAG) || true

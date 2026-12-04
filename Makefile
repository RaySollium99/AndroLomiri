install-xbuild:
	cargo install --path ./patches/xbuild/xbuild --force

build: install-xbuild
	x build --release --platform android --arch arm64 --format apk

build-docker:
	docker build -t androlomiri-build-image .
	docker create --name androlomiri-build-container androlomiri-build-image
	docker cp androlomiri-build-container:/app/target ./target
	docker rm androlomiri-build-container
	docker rmi androlomiri-build-image

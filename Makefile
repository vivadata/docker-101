
hello :
	echo "hello"

build: 
	docker build -t ${IMAGE} .

run: build
	docker run -p ${PORT}:${PORT} -e PORT=${PORT} ${IMAGE} 

build_gcp:
	docker build -t ${LOCATION}-docker.pkg.dev/${PROJECT_ID}/${REPOSITORY}/${IMAGE} .

build_gcp_mac:
	docker build --platform linux/amd64 -t ${LOCATION}-docker.pkg.dev/${PROJECT_ID}/${REPOSITORY}/${IMAGE} .

push_gcp: build_gcp
	docker push ${LOCATION}-docker.pkg.dev/${PROJECT_ID}/${REPOSITORY}/${IMAGE}
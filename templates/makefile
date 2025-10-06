.PHONY: init plan apply build push deploy destroy

init:
	cd terraform && terraform init

plan:
	cd terraform && terraform plan -var-file dev.tfvars

apply:
	cd terraform && terraform apply -var-file dev.tfvars -auto-approve

build:
	cd app && docker build -t sample-webapp .

push:
	docker tag sample-webapp:latest <ECR_REPO_URL>:dev
	docker push <ECR_REPO_URL>:dev

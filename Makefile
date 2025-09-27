deploy:
	@echo "Deploying the challenge..."
	docker compose up --build -d
	@echo "Waiting for Flask to be ready..."
	@sleep 5  # Give it some time
	@until curl -s --head --request GET http://localhost:8080 | grep "200 OK" > /dev/null; do \
		echo "Waiting for Flask to start..."; \
		sleep 2; \
	done
	@echo "Flask is up and running on port 8080!"

# Target to run proof of concept exploits
poc:
	@python ./pocs/poc.py

# Target to run unit tests  after [tests > /dev/null 2>&1]
test:
	@python3 -m unittest discover -s tests > /dev/null 2>&1 || (echo "Tests failed!" && exit 1)
	@echo "Tests Passed"


local_push:
	docker build ./src -t 127.0.0.1:5000/team06_containment:latest
	docker build ./pocs -t 127.0.0.1:5000/team06_containment_pocs:latest
	docker build ./tests -t 127.0.0.1:5000/team06_containment_utest:latest
	docker push 127.0.0.1:5000/team06_containment:latest
	docker push 127.0.0.1:5000/team06_containment_pocs:latest
	docker push 127.0.0.1:5000/team06_containment_utest:latest
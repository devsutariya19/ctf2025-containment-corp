FROM python:3.12-slim
# Mimic the chal
RUN mkdir /tests
WORKDIR /tests
COPY . .

RUN apt update
RUN apt install -y make

RUN pip install --upgrade pip && pip install -r requirements.txt

ENTRYPOINT [ "make", "test" ]
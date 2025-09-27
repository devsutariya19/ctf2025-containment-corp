FROM app:8080/app:latest

COPY secure-patch.patch /app

WORKDIR /app

USER root
## Create a patcher user
RUN useradd -m patcher
## Chown just the patchable files to the patcher user
RUN chown patcher:patcher /app/app.py

USER patcher

## The patch is a lz4 build arg named PATCH_CONTENT
RUN echo "$PATCH_CONTENT" | base64 -d | lz4 -d | patch -p1

USER ctf

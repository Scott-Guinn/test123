FROM debian:bookworm-slim
LABEL maintainer="scottguinn@webscalenetworks.com"

# 1. Declare the build arguments so the Docker context knows to expect them
ARG CUSTOM_VAR_1
ARG CUSTOM_VAR_2

# 2. Print them to standard out so Kaniko captures them in the build logs
RUN echo "--- STARTING KANIKO BUILD ARG TEST ---" && \
    echo "CUSTOM_VAR_1 is: ${CUSTOM_VAR_1}" && \
    echo "CUSTOM_VAR_2 is: ${CUSTOM_VAR_2}" && \
    echo "--- KANIKO BUILD ARG TEST COMPLETE ---"

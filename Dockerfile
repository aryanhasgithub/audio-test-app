ARG BUILD_FROM
FROM ${BUILD_FROM}

# Install Python and audio tools
RUN apt-get update && \
    apt-get install --yes --no-install-recommends \
    avahi-utils alsa-utils libportaudio2 portaudio19-dev \
    build-essential libmpv-dev python3.13-venv python3 pulseaudio-utils 
# Copy all rootfs files into the container
COPY rootfs /

# Make scripts executable
RUN chmod +x /run.sh
CMD [ "/run.sh" ]


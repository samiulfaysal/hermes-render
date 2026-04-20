# Use the official image directly
FROM docker.io/nousresearch/hermes-agent:latest

# Set the storage path
ENV HERMES_HOME=/data

# Create the auto-pairing script
RUN printf '#!/bin/bash\nif [ -n "$PAIRING_CODE" ]; then /opt/hermes/docker/entrypoint.sh pairing approve telegram "$PAIRING_CODE" || true; fi\nexec /opt/hermes/docker/entrypoint.sh "$@"\n' > /start.sh && chmod +x /start.sh

# Render uses standard ports, so we expose the API on 8000
EXPOSE 8000

ENTRYPOINT ["/start.sh"]
CMD ["gateway", "run"]

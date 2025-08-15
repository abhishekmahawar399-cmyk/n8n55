# Deploy n8n on Railway using the official image
FROM n8nio/n8n:latest

# --- Security & timezone (baked in per user request) ---
ENV GENERIC_TIMEZONE=Asia/Kolkata
ENV N8N_BASIC_AUTH_ACTIVE=true
ENV N8N_BASIC_AUTH_USER=uvgenius62
ENV N8N_BASIC_AUTH_PASSWORD=Neeraj@9828
ENV N8N_ENCRYPTION_KEY=b93a7c0fa5dd6e1827b12f171ae262908569e100bbeb6382efbae35b7952854a

# Expose the n8n port
EXPOSE 5678

# (Optional) You can uncomment to enable basic healthcheck
# HEALTHCHECK --interval=30s --timeout=5s --retries=5 CMD wget -qO- http://localhost:5678/healthz || exit 1

# The base image already sets the correct entrypoint to start n8n

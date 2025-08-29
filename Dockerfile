# Use the specified Bitnami Keycloak image as the base
FROM docker.io/bitnami/keycloak:26.3.3
LABEL maintainer=support@fast.bi

# Switch to root user to have permission to copy files
USER root

# Copy your local theme files to the Keycloak themes directory
COPY themes /opt/bitnami/keycloak/themes/

# Set the correct permissions for the new theme files
RUN chown -R 1001:root /opt/bitnami/keycloak/themes && \
    chmod -R g+rwX /opt/bitnami/keycloak/themes

# Switch back to the non-root user
USER 1001
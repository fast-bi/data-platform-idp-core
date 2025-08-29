# Data Platform IDP Core

Keycloak-based identity provider image for Fast.BI. Provides SSO, user management, and branding via custom themes.

## Overview

This image packages Fast.BI Keycloak themes and configuration on top of Bitnami Keycloak. It is used as the platform-wide Identity Provider (IdP) for single sign-on, user management, and federation.

## Docker Image

### Base Image
- **Base**: bitnami/keycloak:26.3.3

### Build

```bash
# Build the image
./build.sh

# Or manually
docker build -t data-platform-idp-core .
```

## Themes

The image includes Fast.BI themes placed under `/opt/bitnami/keycloak/themes/fastbi` for:
- `login`
- `account`
- `admin`

To select the theme, set the following Keycloak realm settings:
- Login Theme: `fastbi`
- Account Theme: `fastbi`
- Admin Console Theme: `fastbi`

## Configuration (env examples)

- `KEYCLOAK_ADMIN` / `KEYCLOAK_ADMIN_PASSWORD` – bootstrap admin user
- `KC_PROXY` – proxy mode (e.g., `edge`)
- `KC_HOSTNAME` – external hostname
- `KC_DB` / `KC_DB_URL` / `KC_DB_USERNAME` / `KC_DB_PASSWORD` – database settings
- `JAVA_OPTS_APPEND` – JVM tuning if needed

Refer to Bitnami Keycloak docs for the full list of environment variables and Helm values.

## Usage

- Deploy as a StatefulSet/Deployment and expose via Ingress
- Configure realms, identity providers, and clients per Fast.BI environments
- Apply the `fastbi` themes in realm settings

## Getting Help

- **Documentation**: https://wiki.fast.bi
- **Issues**: https://github.com/fast-bi/data-platform-idp-core/issues
- **Email**: support@fast.bi

## License

This project is licensed under the MIT License - see the LICENSE file for details.

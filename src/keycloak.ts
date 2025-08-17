import Keycloak from 'keycloak-js';

// Keycloak configuration based on docker-compose setup
const keycloakConfig = {
  url: 'http://localhost:9001',
  realm: 'etheriadashboard',
  clientId: 'frontend-etheriadashboard', // Default client ID - may need to be created in Keycloak admin
};

// Initialize Keycloak instance
const keycloak = new Keycloak(keycloakConfig);

export default keycloak;

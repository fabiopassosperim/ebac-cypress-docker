FROM cypress/included:16.5.0
WORKDIR /e2e
COPY package*.json ./
RUN npm ci
COPY cypress.config.js .
COPY cypress ./cypress
CMD ["npx", "cypress", "run"]



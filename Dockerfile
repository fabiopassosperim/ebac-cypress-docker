FROM cypress/included:16.5.0
WORKDIR /e2e
COPY package*.json ./
RUN npm ci
COPY cypress.config.js .
COPY cypress ./cypress
CMD ["npx", "cypress", "run"]

docker run --rm \
--memory=1500m \
--cpus=2 \
-v "$(pwd)/logs-cypress/videos:/e2e/cypress/videos"\
-v "$(pwd)/logs-cypress/screenshots:/e2e/cypress/screenshots"\
teste-cypress
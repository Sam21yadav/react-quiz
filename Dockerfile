# Step 1: Build stage
FROM node:18-alpine

# Set working directory
WORKDIR /src

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy source code
COPY . .

# Build the React app
# RUN npm run build

# Step 2: Production stage
# FROM nginx:stable-alpine

# Copy React build output to Nginx HTML directory
# COPY --from=build /src/build /usr/share/nginx/html

# Copy the data folder (for json-server)
# COPY --from=build src/data /src/data

# Install json-server in the production stage
# RUN apk add --no-cache nodejs npm \
#     && npm install -g json-server

# Expose ports
EXPOSE 80 
EXPOSE 8000 

# Start Nginx and json-server
# CMD ["sh", "-c", "nginx -g 'daemon off;' & json-server --watch /src/data/questions.json --port 8000"]

CMD [ "sh", "-c", "npm run start & npx json-server --watch data/questions.json --host 0.0.0.0 --port 8000" ]

# FROM node:20-alpine

# WORKDIR /app

# COPY package*.json ./


# RUN npm install

# COPY . .

# EXPOSE 3000 8000

# CMD ["npm", "run", "dev"]
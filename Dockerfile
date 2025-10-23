# Use Node.js base image
FROM node:18

# Create app directory
WORKDIR /usr/src/app

# Copy package files
COPY package*.json ./
RUN npm install

# Copy rest of the files
COPY . .

# Expose app port
EXPOSE 3000

# Run the app
CMD ["node", "app.js"]

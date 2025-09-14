#base images
FROM node:20-alpine3.18

#set the working directory
WORKDIR /app

#copy package.json and package-lock.json
#COPY package.json .
#COPY package-lock.json .

COPY package*.json ./


RUN npm install

#copy the rest of the application files
COPY . .

EXPOSE 3000-3005


#start the application
CMD [ "npm", "start" ]


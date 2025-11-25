# node 
FROM node:20-alpine 

# set the work direc
WORKDIR /app

# copy Package.json 
COPY package*.json ./

#install dependencies 
RUN npm install
#copy rest of files 
COPY . .

#Expose the POrt 
EXPOSE 3000

#start the App 
CMD ["npm" ,"start"]

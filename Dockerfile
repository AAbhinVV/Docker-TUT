#first tell base image (what OS u want to use)

FROM node:latest

#to push the code files in our image
#can give any path for copying files
#COPY index.js /home/app/index.js 
#COPY package.json /home/app/package.json

COPY . /home/app

#now we enter the wokr directory where files are saved
WORKDIR /home/app

#installing dependencies and nodemodules in workdir
RUN npm install

CMD ["node", "index"]

#now docker build -t(tag) myapp(any name) (now tell where is docker file) .


EXPOSE 3000
#exposes the docker runnning port to actual network

#when runnning in terminal docker urn -p 3000:3000(second one is docker port)(port mapping from docker to localmachine port) myapp
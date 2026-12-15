# Client -- React (Vite) dev server, port 5173
FROM node:20

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

EXPOSE 5173
# --host makes the dev server listen on 0.0.0.0 so it is reachable
# from outside the container.
CMD ["npm", "run", "dev", "--", "--host"]

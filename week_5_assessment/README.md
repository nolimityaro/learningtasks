# Dockerizing an HTML App and Pushing to Docker Hub

This is a documentation of the steps I took to dockerize my HTML app, run it locally, and push it to Docker Hub.

---

## Steps

### 1. Create an HTML App and Push to GitHub
I created an HTML app and pushed it to my GitHub repository. You can view the repository here:  
(https://github.com/nolimityaro/MyFirstWebsite)

---

### 2. Create a Dockerfile
I created a `Dockerfile` using the following command in my terminal:

```bash
vim Dockerfile
```

In the `Dockerfile`, I wrote the following:

```dockerfile
FROM nginx:latest
COPY ./MyFirstWebsite /usr/share/nginx/html
EXPOSE 80
```

---

### 3. Build the Docker Image
I saved the `Dockerfile` and ran the following command to build an image:

```bash
docker build -t blockopssamplewebpage:1.0 .
```

---

### 4. Run the Docker Container
I ran the following command to start a container from the image and verify that the app works:

```bash
docker run -d blockopssamplewebpage:1.0
```

I confirmed that the container was running successfully.

---

### 5. Push the Image to Docker Hub
To push the image to Docker Hub, I followed these steps:

1. **Create a Repository on Docker Hub**  
   I created a new repository on Docker Hub with the same name as the image: `nolimityaro/blockopssamplewebpage`.

2. **Rename the Local Image**  
   I renamed the local image to match the Docker Hub repository name using the following command:

   ```bash
   docker tag blockopssamplewebpage:1.0 nolimityaro/blockopssamplewebpage:1.0
   ```

3. **Log in to Docker Hub**  
   I logged into Docker Hub using the following command and entered my username and password when prompted:

   ```bash
   docker login
   ```

4. **Push the Image to Docker Hub**  
   Finally, I pushed the image to Docker Hub using the following command:

   ```bash
   docker push nolimityaro/blockopssamplewebpage:1.0
   ```

---

### 6. View the Image on Docker Hub
You can view the pushed image on Docker Hub here:  
(https://hub.docker.com/repository/docker/nolimityaro/blockopssamplewebpage/general)

---

## Conclusion
This process successfully dockerized my HTML app, ran it locally, and pushed it to Docker Hub for easy sharing and deployment.
```

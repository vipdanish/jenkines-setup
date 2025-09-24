# Use a lightweight Nginx image
FROM nginx:alpine

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy project files (HTML, CSS, JS) into nginx web root
COPY . /usr/share/nginx/html

# Expose port 80 for serving
EXPOSE 80

# Start Nginx server
CMD ["nginx", "-g", "daemon off;"]

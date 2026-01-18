# Use a lightweight Python image as the base
FROM python:3.9-slim  

# Set the working directory inside the container
WORKDIR /app  

# Copy the application file from the host to the container
ADD app.py /app/app.py  

# Install the necessary Python library
RUN pip install flask  

# Expose the port where the app will listen
EXPOSE 5000  

# Specify the default command to run the application
CMD ["python", "app.py"]
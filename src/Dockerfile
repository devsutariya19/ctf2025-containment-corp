# Use a lightweight Python 3.10 image
FROM python:3.10

# Create a dedicated user and group
RUN groupadd -r ctf && useradd -r -g ctf ctf

# Set the working directory inside the container
WORKDIR /app

# Copy application files
COPY app.py /app/
COPY templates /app/templates/
COPY requirements.txt /app/

# Install ping utility (and clean up APT cache)
RUN apt-get update && apt-get install -y iputils-ping && rm -rf /var/lib/apt/lists/*

RUN apt update

RUN apt install -y lz4 patch curl

# Copy flag file to a restricted location
COPY flag.txt /flag.txt

# Set permissions for the flag file
RUN chown root:ctf /flag.txt && chmod 440 /flag.txt


# Install Python dependencies
RUN pip install -r requirements.txt

# Set permissions for application files
RUN chown -R ctf:ctf /app

# Expose port 8080 for the Flask app
EXPOSE 8080

# Run the Flask app as the ctf
CMD ["gunicorn", "--user", "ctf", "--group", "ctf", "--bind", "0.0.0.0:8080", "app:app"]
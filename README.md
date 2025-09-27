# Containment Corp - HackPack CTF Challenge

> **Welcome to Containment Corp** - Where everything's supposedly under wraps, but a mischievous request might just let the cat out of the bag.

## 📋 Challenge Information

- **Category:** Web Security
- **Difficulty:** Easy
- **CWE:** [CWE-78 - OS Command Injection](https://cwe.mitre.org/data/definitions/78.html)
- **Author:** Team 06
- **Flag Format:** `hackpackCTF{...}`

## 🎯 Challenge Description

This CTF challenge presents a web application for Containment Corp that appears to be a simple ping utility. However, beneath the surface lurks a critical security vulnerability that could allow attackers to break out of the intended functionality and execute arbitrary commands on the system.

Your mission is to identify and exploit the vulnerability to retrieve the hidden flag.

## 🏗️ Architecture

The challenge consists of a Flask-based web application with the following components:

- **Web Server:** Flask application with rate limiting
- **Core Functionality:** Network ping utility
- **Security Feature:** Request rate limiting (60 requests per minute)
- **Vulnerability:** Command injection in user input processing

## 🚀 Quick Start

### Prerequisites

- Docker and Docker Compose
- Python 3.x (for local development)

### Running the Challenge

1. **Start the main application:**
   ```bash
   docker compose up -d --build
   ```

2. **Access the application:**
   - Open your browser and navigate to `http://localhost:5000`
   - The application will present a simple interface for network diagnostics

### Development and Testing

#### Running Proof of Concept (PoC)

```bash
cd pocs
docker build -t containment-poc .
docker run --network="host" -it containment-poc
```

#### Running Tests

```bash
cd tests
docker build -t containment-tests .
docker run --network="host" -it containment-tests
```

#### Local Development

```bash
cd src
pip3 install -r requirements.txt
python3 app.py
```

## 🐛 Vulnerability Hints

- The application processes user input for network diagnostics
- Pay attention to how user input is handled and executed
- Consider what happens when special characters are included in the input
- Think about command chaining and injection techniques

## 📝 Educational Objectives

This challenge is designed to teach:

1. **Command Injection Vulnerabilities:** Understanding how unsanitized input can lead to arbitrary command execution
2. **Input Validation:** The importance of proper input sanitization
3. **Secure Coding Practices:** How to safely handle user input in system commands
4. **Defense in Depth:** Why multiple security layers are necessary

## 🏆 Success Criteria

You have successfully completed this challenge when you:

1. Identify the command injection vulnerability
2. Exploit the vulnerability to execute arbitrary commands
3. Retrieve the flag from the system
4. (Optional) Develop and implement a security patch

## ⚠️ Ethical Notice

This challenge is for educational purposes only. The techniques demonstrated should only be used in authorized penetration testing, security research, or educational environments. Do not use these techniques against systems you do not own or do not have explicit permission to test.
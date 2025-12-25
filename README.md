# CGI Scripts Demonstration

This project demonstrates CGI (Common Gateway Interface) scripts in three different languages: Bash, Python, and C.

## Project Structure

```
.
├── cgi-bin/          # CGI scripts directory
│   ├── hello.sh      # Bash hello world script
│   ├── form.sh       # Bash form handler script
│   ├── hello.py      # Python hello world script
│   ├── form.py       # Python form handler script
│   ├── hello.c       # C hello world source
│   ├── form.c        # C form handler source
│   └── Makefile      # Makefile to compile C scripts
├── Dockerfile        # Ubuntu-based Apache HTTP Server with CGI support
├── docker-compose.yml # Docker Compose configuration
└── README.md         # This file
```

## Prerequisites

- Docker and Docker Compose installed
- Make (for compiling C scripts)
- GCC compiler (for compiling C scripts)

## Setup Instructions

### 1. Compile C Scripts

Before building the Docker image, compile the C scripts:

```bash
cd cgi-bin
make
cd ..
```

This will create the `hello` and `form` binaries from the C source files.

### 2. Build and Start the Apache Server

```bash
docker-compose up --build
```

The Apache server will start on port 8080.

### 3. Access the CGI Scripts

Once the server is running, you can access the CGI scripts via your web browser:

#### Bash Scripts
- Hello World: http://localhost:8080/cgi-bin/hello.sh
- Form Handler: http://localhost:8080/cgi-bin/form.sh

#### Python Scripts
- Hello World: http://localhost:8080/cgi-bin/hello.py
- Form Handler: http://localhost:8080/cgi-bin/form.py

#### C Scripts
- Hello World: http://localhost:8080/cgi-bin/hello
- Form Handler: http://localhost:8080/cgi-bin/form

## Script Features

### Hello World Scripts
Each hello world script displays:
- Script name
- Request method
- Server name and port
- Current timestamp
- User agent information
- Remote address (where available)

### Form Handler Scripts
Each form handler script:
- Accepts both GET and POST requests
- Parses and displays form parameters
- Includes test forms for both GET and POST methods
- Handles URL encoding/decoding

## Testing the Form Handlers

1. Navigate to any form handler URL (e.g., http://localhost:8080/cgi-bin/form.sh)
2. Fill out the form fields (Name, Email, Message)
3. Submit using either the GET or POST button
4. The script will display the submitted parameters

## Stopping the Server

Press `Ctrl+C` in the terminal where docker-compose is running, or run:

```bash
docker-compose down
```

## Recompiling C Scripts

If you modify the C source files, recompile them:

```bash
cd cgi-bin
make clean
make
cd ..
```

Then rebuild the Docker container:

```bash
docker-compose up --build
```

## Notes

- The Docker image is based on Ubuntu 22.04 with Apache, Python 3, and bash installed
- The `cgi-bin` directory is mounted as a read-only volume in the Docker container at `/usr/lib/cgi-bin/`
- All scripts must have execute permissions (handled by the Dockerfile)
- The Apache server is configured to execute CGI scripts from `/cgi-bin/` only
- C binaries must be compiled before building the Docker image
- Apache CGI module is enabled and configured to handle `.cgi`, `.pl`, `.py`, and `.sh` file extensions

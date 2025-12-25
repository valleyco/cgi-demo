# Stage 1: Build stage - Compile C scripts
FROM ubuntu:22.04 AS builder

# Install build tools
RUN apt-get update && \
    apt-get install -y build-essential && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /usr/src/cgi-bin

# Copy C source files and Makefile
COPY cgi-bin/hello.c cgi-bin/form.c cgi-bin/Makefile ./

# Compile C scripts
RUN make

# Stage 2: Runtime stage - Apache with CGI support
FROM ubuntu:22.04

# Install Apache, Python 3, bash, and required packages
RUN apt-get update && \
    apt-get install -y apache2 python3 bash && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*
RUN apt-get update && apt-get install -y python3-pip
RUN pip install legacy-cgi

# Enable CGI module
RUN a2enmod cgi

# Create cgi-bin directory
RUN mkdir -p /usr/lib/cgi-bin

# Configure Apache for CGI
RUN echo '<Directory "/usr/lib/cgi-bin">' > /etc/apache2/conf-available/cgi-bin.conf && \
    echo '    AllowOverride None' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo '    Options +ExecCGI' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo '    AddHandler cgi-script .cgi .pl .py .sh' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo '    Require all granted' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo '</Directory>' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo '' >> /etc/apache2/conf-available/cgi-bin.conf && \
    echo 'ScriptAlias /cgi-bin/ /usr/lib/cgi-bin/' >> /etc/apache2/conf-available/cgi-bin.conf

# Enable the CGI configuration
RUN a2enconf cgi-bin

# Copy bash and Python scripts from host
COPY cgi-bin/*.sh cgi-bin/*.py /usr/lib/cgi-bin/

# Copy compiled C binaries from builder stage to a safe location
COPY --from=builder /usr/src/cgi-bin/hello /usr/src/cgi-bin/form /opt/cgi-bin-binaries/

# Make binaries executable
RUN chmod +x /opt/cgi-bin-binaries/hello && \
    chmod +x /opt/cgi-bin-binaries/form

# Create entrypoint script to copy binaries after volume mount
RUN echo '#!/bin/bash' > /entrypoint.sh && \
    echo 'cp /opt/cgi-bin-binaries/hello /usr/lib/cgi-bin/ 2>/dev/null || true' >> /entrypoint.sh && \
    echo 'cp /opt/cgi-bin-binaries/form /usr/lib/cgi-bin/ 2>/dev/null || true' >> /entrypoint.sh && \
    echo 'chmod +x /usr/lib/cgi-bin/hello /usr/lib/cgi-bin/form 2>/dev/null || true' >> /entrypoint.sh && \
    echo 'exec apache2ctl -D FOREGROUND' >> /entrypoint.sh && \
    chmod +x /entrypoint.sh

# Expose port 80
EXPOSE 80

# Use entrypoint to restore binaries before starting Apache
ENTRYPOINT ["/entrypoint.sh"]

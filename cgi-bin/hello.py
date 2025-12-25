#!/usr/bin/env python3

import os
import cgi
from datetime import datetime

# Simple Hello World CGI script
print("Content-Type: text/html")
print("")
print("<!DOCTYPE html>")
print("<html><head><title>CGI Hello World - Python</title></head>")
print("<body>")
print("<h1>Hello World from Python CGI!</h1>")
print("<h2>Script Information</h2>")
print("<ul>")
print(
    f"<li><strong>Script Name:</strong> {os.environ.get('SCRIPT_NAME', 'N/A')}</li>")
print(
    f"<li><strong>Request Method:</strong> {os.environ.get('REQUEST_METHOD', 'N/A')}</li>")
print(
    f"<li><strong>Server Name:</strong> {os.environ.get('SERVER_NAME', 'N/A')}</li>")
print(
    f"<li><strong>Server Port:</strong> {os.environ.get('SERVER_PORT', 'N/A')}</li>")
print(
    f"<li><strong>Current Time:</strong> {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}</li>")
print(
    f"<li><strong>User Agent:</strong> {os.environ.get('HTTP_USER_AGENT', 'N/A')}</li>")
print(
    f"<li><strong>Remote Address:</strong> {os.environ.get('REMOTE_ADDR', 'N/A')}</li>")
print("</ul>")
print("<p><a href='/cgi-bin/form.py'>Try the form handler</a></p>")
print("</body></html>")

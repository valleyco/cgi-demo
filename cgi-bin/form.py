#!/usr/bin/env python3

import os
import cgi
import sys

# Form handling CGI script for GET and POST methods

print("Content-Type: text/html")
print("")

request_method = os.environ.get('REQUEST_METHOD', 'GET')

print("<!DOCTYPE html>")
print("<html><head><title>CGI Form Handler - Python</title></head>")
print("<body>")
print("<h1>Form Handler - Python CGI</h1>")
print(f"<h2>Request Method: {request_method}</h2>")

if request_method == "GET":
    print("<h3>GET Parameters:</h3>")
    query_string = os.environ.get('QUERY_STRING', '')
    if query_string:
        form = cgi.FieldStorage()
        print("<ul>")
        for key in form.keys():
            value = form.getvalue(key)
            print(
                f"<li><strong>{cgi.escape(key)}:</strong> {cgi.escape(str(value))}</li>")
        print("</ul>")
    else:
        print("<p>No parameters provided</p>")
elif request_method == "POST":
    print("<h3>POST Parameters:</h3>")
    try:
        form = cgi.FieldStorage()
        if form.list:
            print("<ul>")
            for key in form.keys():
                value = form.getvalue(key)
                print(
                    f"<li><strong>{cgi.escape(key)}:</strong> {cgi.escape(str(value))}</li>")
            print("</ul>")
        else:
            print("<p>No POST data provided</p>")
    except Exception as e:
        print(f"<p>Error parsing POST data: {cgi.escape(str(e))}</p>")

print("<hr>")
print("<h3>Test Form</h3>")
print("<form method='GET' action='/cgi-bin/form.py'>")
print("<p><label>Name: <input type='text' name='name' value=''></label></p>")
print("<p><label>Email: <input type='email' name='email' value=''></label></p>")
print("<p><label>Message: <textarea name='message'></textarea></label></p>")
print("<p><button type='submit'>Submit via GET</button></p>")
print("</form>")

print("<form method='POST' action='/cgi-bin/form.py'>")
print("<p><label>Name: <input type='text' name='name' value=''></label></p>")
print("<p><label>Email: <input type='email' name='email' value=''></label></p>")
print("<p><label>Message: <textarea name='message'></textarea></label></p>")
print("<p><button type='submit'>Submit via POST</button></p>")
print("</form>")

print("<p><a href='/cgi-bin/hello.py'>Back to Hello World</a></p>")
print("</body></html>")

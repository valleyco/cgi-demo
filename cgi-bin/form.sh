#!/bin/bash

# Form handling CGI script for GET and POST methods

echo "Content-Type: text/html"
echo ""

# Function to parse query string
parse_query_string() {
    local query_string="$1"
    echo "$query_string" | sed 's/&/\n/g' | sed 's/+/ /g' | while IFS='=' read -r key value; do
        value=$(echo "$value" | sed 's/%\([0-9A-F][0-9A-F]\)/\\\\x\1/g' | xargs -0 printf '%b')
        echo "$key=$value"
    done
}

# Function to decode URL encoding
url_decode() {
    echo "$1" | sed 's/+/ /g' | sed 's/%\([0-9A-F][0-9A-F]\)/\\\\x\1/g' | xargs -0 printf '%b'
}

echo "<!DOCTYPE html>"
echo "<html><head><title>CGI Form Handler - Bash</title></head>"
echo "<body>"
echo "<h1>Form Handler - Bash CGI</h1>"
echo "<h2>Request Method: ${REQUEST_METHOD:-N/A}</h2>"

if [ "$REQUEST_METHOD" = "GET" ]; then
    echo "<h3>GET Parameters:</h3>"
    if [ -n "$QUERY_STRING" ]; then
        echo "<ul>"
        echo "$QUERY_STRING" | sed 's/&/\n/g' | while IFS='=' read -r key value; do
            value=$(url_decode "$value")
            echo "<li><strong>$key:</strong> $value</li>"
        done
        echo "</ul>"
    else
        echo "<p>No parameters provided</p>"
    fi
elif [ "$REQUEST_METHOD" = "POST" ]; then
    echo "<h3>POST Parameters:</h3>"
    if [ -n "$CONTENT_LENGTH" ] && [ "$CONTENT_LENGTH" -gt 0 ]; then
        read -n "$CONTENT_LENGTH" POST_DATA
        echo "<ul>"
        echo "$POST_DATA" | sed 's/&/\n/g' | while IFS='=' read -r key value; do
            value=$(url_decode "$value")
            echo "<li><strong>$key:</strong> $value</li>"
        done
        echo "</ul>"
    else
        echo "<p>No POST data provided</p>"
    fi
fi

echo "<hr>"
echo "<h3>Test Form</h3>"
echo "<form method='GET' action='/cgi-bin/form.sh'>"
echo "<p><label>Name: <input type='text' name='name' value=''></label></p>"
echo "<p><label>Email: <input type='email' name='email' value=''></label></p>"
echo "<p><label>Message: <textarea name='message'></textarea></label></p>"
echo "<p><button type='submit'>Submit via GET</button></p>"
echo "</form>"

echo "<form method='POST' action='/cgi-bin/form.sh'>"
echo "<p><label>Name: <input type='text' name='name' value=''></label></p>"
echo "<p><label>Email: <input type='email' name='email' value=''></label></p>"
echo "<p><label>Message: <textarea name='message'></textarea></label></p>"
echo "<p><button type='submit'>Submit via POST</button></p>"
echo "</form>"

echo "<p><a href='/cgi-bin/hello.sh'>Back to Hello World</a></p>"
echo "</body></html>"

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

// Simple Hello World CGI script
int main(void)
{
    char *script_name = getenv("SCRIPT_NAME");
    char *request_method = getenv("REQUEST_METHOD");
    char *server_name = getenv("SERVER_NAME");
    char *server_port = getenv("SERVER_PORT");
    char *user_agent = getenv("HTTP_USER_AGENT");
    char *remote_addr = getenv("REMOTE_ADDR");

    time_t now = time(NULL);
    char *time_str = ctime(&now);
    time_str[strlen(time_str) - 1] = '\0'; // Remove newline

    printf("Content-Type: text/html\r\n");
    printf("\r\n");
    printf("<!DOCTYPE html>\n");
    printf("<html><head><title>CGI Hello World - C</title></head>\n");
    printf("<body>\n");
    printf("<h1>Hello World from C CGI!</h1>\n");
    printf("<h2>Script Information</h2>\n");
    printf("<ul>\n");
    printf("<li><strong>Script Name:</strong> %s</li>\n", script_name ? script_name : "N/A");
    printf("<li><strong>Request Method:</strong> %s</li>\n", request_method ? request_method : "N/A");
    printf("<li><strong>Server Name:</strong> %s</li>\n", server_name ? server_name : "N/A");
    printf("<li><strong>Server Port:</strong> %s</li>\n", server_port ? server_port : "N/A");
    printf("<li><strong>Current Time:</strong> %s</li>\n", time_str);
    printf("<li><strong>User Agent:</strong> %s</li>\n", user_agent ? user_agent : "N/A");
    printf("<li><strong>Remote Address:</strong> %s</li>\n", remote_addr ? remote_addr : "N/A");
    printf("</ul>\n");
    printf("<p><a href='/cgi-bin/form'>Try the form handler</a></p>\n");
    printf("</body></html>\n");

    return 0;
}

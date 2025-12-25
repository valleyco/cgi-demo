#include <stdio.h>
#include <stdlib.h>
#include <string.h>

// URL decode function
void url_decode(char *str)
{
    char *src = str;
    char *dst = str;

    while (*src)
    {
        if (*src == '+')
        {
            *dst = ' ';
            src++;
            dst++;
        }
        else if (*src == '%' && src[1] && src[2])
        {
            int value;
            sscanf(src + 1, "%2x", &value);
            *dst = (char)value;
            src += 3;
            dst++;
        }
        else
        {
            *dst = *src;
            src++;
            dst++;
        }
    }
    *dst = '\0';
}

// Parse and print parameters
void parse_params(char *query_string)
{
    char *key, *value;
    char *token;
    char *saveptr;

    if (!query_string || strlen(query_string) == 0)
    {
        printf("<p>No parameters provided</p>\n");
        return;
    }

    printf("<ul>\n");
    token = strtok_r(query_string, "&", &saveptr);
    while (token != NULL)
    {
        key = token;
        value = strchr(token, '=');
        if (value)
        {
            *value = '\0';
            value++;
            url_decode(key);
            url_decode(value);
            printf("<li><strong>%s:</strong> %s</li>\n", key, value);
        }
        token = strtok_r(NULL, "&", &saveptr);
    }
    printf("</ul>\n");
}

// Read POST data
char *read_post_data(int content_length)
{
    char *buffer = malloc(content_length + 1);
    if (!buffer)
    {
        return NULL;
    }

    int bytes_read = 0;
    int c;
    while (bytes_read < content_length && (c = getchar()) != EOF)
    {
        buffer[bytes_read++] = c;
    }
    buffer[bytes_read] = '\0';

    return buffer;
}

int main(void)
{
    char *request_method = getenv("REQUEST_METHOD");
    char *query_string = getenv("QUERY_STRING");
    char *content_length_str = getenv("CONTENT_LENGTH");
    int content_length = 0;

    if (content_length_str)
    {
        content_length = atoi(content_length_str);
    }

    printf("Content-Type: text/html\r\n");
    printf("\r\n");
    printf("<!DOCTYPE html>\n");
    printf("<html><head><title>CGI Form Handler - C</title></head>\n");
    printf("<body>\n");
    printf("<h1>Form Handler - C CGI</h1>\n");
    printf("<h2>Request Method: %s</h2>\n", request_method ? request_method : "N/A");

    if (request_method && strcmp(request_method, "GET") == 0)
    {
        printf("<h3>GET Parameters:</h3>\n");
        if (query_string)
        {
            char *query_copy = malloc(strlen(query_string) + 1);
            strcpy(query_copy, query_string);
            parse_params(query_copy);
            free(query_copy);
        }
        else
        {
            printf("<p>No parameters provided</p>\n");
        }
    }
    else if (request_method && strcmp(request_method, "POST") == 0)
    {
        printf("<h3>POST Parameters:</h3>\n");
        if (content_length > 0)
        {
            char *post_data = read_post_data(content_length);
            if (post_data)
            {
                parse_params(post_data);
                free(post_data);
            }
            else
            {
                printf("<p>Error reading POST data</p>\n");
            }
        }
        else
        {
            printf("<p>No POST data provided</p>\n");
        }
    }

    printf("<hr>\n");
    printf("<h3>Test Form</h3>\n");
    printf("<form method='GET' action='/cgi-bin/form'>\n");
    printf("<p><label>Name: <input type='text' name='name' value=''></label></p>\n");
    printf("<p><label>Email: <input type='email' name='email' value=''></label></p>\n");
    printf("<p><label>Message: <textarea name='message'></textarea></label></p>\n");
    printf("<p><button type='submit'>Submit via GET</button></p>\n");
    printf("</form>\n");

    printf("<form method='POST' action='/cgi-bin/form'>\n");
    printf("<p><label>Name: <input type='text' name='name' value=''></label></p>\n");
    printf("<p><label>Email: <input type='email' name='email' value=''></label></p>\n");
    printf("<p><label>Message: <textarea name='message'></textarea></label></p>\n");
    printf("<p><button type='submit'>Submit via POST</button></p>\n");
    printf("</form>\n");

    printf("<p><a href='/cgi-bin/hello'>Back to Hello World</a></p>\n");
    printf("</body></html>\n");

    return 0;
}

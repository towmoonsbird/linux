//
// Created by morningdrizzle on 2026/10/7.
//
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <errno.h>
#include <sys/fcntl.h>


int main(int argc, char *argv[])
{
    if (argc < 2)
    {
        perror("Usage: mycat text1 text2");
        exit(1);
    }
    ssize_t n;
    n =argc;
    char buf[10];
    while (--n > 0)
    {
        int fd = open(argv[n], O_RDONLY);
        if (fd < 0)
        {
            perror("open error");
            continue;
        }
        ssize_t r ;
        while (( r = read (fd, buf, sizeof (buf)))>0)
        {
            ssize_t w = write(STDOUT_FILENO, buf, r);
            if (w < 0)
            {
                perror("write error..............");
            }

        }
        close(fd);

    }
    return 0;
}

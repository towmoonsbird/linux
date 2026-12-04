#include <stdio.h>
#include <errno.h>
#include <unistd.h>
#include <fcntl.h>


int main(int argc, char *argv[])
{
    char cwd[1024];
    getcwd(cwd, sizeof(cwd));
    printf("Hello, World!\n");
    fprintf(stderr, "current working directory: %s\n", cwd);

    int src_fd = open("aaa.txt", O_RDONLY);
    if (src_fd < 0)
    {
        perror("打开文件aaa.txt error  ");
    }

    int dst_fd = open("./bbb", O_WRONLY|O_CREAT|O_TRUNC, 0644);
    if (dst_fd < 0)
    {
        perror("打开文件bbb  error");
    }
    char buf[10240];
    ssize_t n;
    while ((n = read(src_fd, buf,sizeof(buf))) > 0)
    {
        ssize_t off = 0;
        while (off < n)
        {
            ssize_t ret = write(dst_fd, buf+off, n-off);
            if (ret < 0)
            {
                perror("write error");
            }
            off += ret;
        }
        write(dst_fd, buf, n);
        printf("%s\n", buf);
    }
    while (1)
    {
        sleep(10);
        printf("这是一个k8s cicd测试循环程序\n");
    }
    return 0;
}

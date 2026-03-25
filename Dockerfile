FROM ubuntu
RUN apt-get update && apt-get install -y python3
CMD ["python3", "-c", "\
def isHappy(n):\n\
    num_list = list(map(int, str(n)))\n\
    check = [n]\n\
    while n != 1:\n\
        n = 0\n\
        for x in num_list:\n\
            n = n + x**2\n\
        if n == 1:\n\
            return True\n\
        if n in check:\n\
            return False\n\
        check.append(n)\n\
        num_list = list(map(int, str(n)))\n\
    return True\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]
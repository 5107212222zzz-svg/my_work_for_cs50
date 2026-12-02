'''help from ai
不想用cs50的get_int ds给我推荐了这个while循环检验
py里面没有char减去字符的用法，这里直接用int（）
整除用//
直接/是除，int型计算也是直接除开
最后检验的写法number[:2]切片用法
ps：读错题目了，应该是从右往左读取
'''
while True:
    number=input("Number:")

    if number.isdigit():
        break
    else :
        print("INVALID")
        exit()

n=len(number)
def  trans(num):
    dig=int(num)
    dig*=2
    sum=dig//10+dig%10
    return sum

SUM0=0
SUM1=0
i=1
while n-1-i>=0:
    SUM0+=trans(number[n-1-i])
    i+=2
i=0
while n-i>=0:
    SUM1+=int(number[n-i-1])
    i+=2
SUM=SUM0+SUM1

if SUM%10!=0:
    print("INVALID")
    exit()

if n==15 and number[:2] in ("34", "37"):
    print("AMEX")
elif n in (13,16) and number [0]=="4":
    print("VISA")
elif n==16 and number[:2] in ("51","52","53","54","55"):
    print("MASTERCARD")
else :
    print("INVALID")

    
    




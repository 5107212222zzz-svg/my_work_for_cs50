#help from ai :
#函数isalpha
#四舍五入函数，顺便了解这个具体的取法，银行家舍入
#向偶数取
#三个计数变量的赋值，不可用逗号分隔语句
#可以sencount,lecount,wordcount=0,0,1
#好像是叫什么元组
paper=input("Enter:")
sencount=0
lecount=0
wordcount=1

for c in paper :
    if c==" ":
        wordcount+=1
    elif c.isalpha() :
        lecount+=1
    elif c in ("?",".","!") :
        sencount+=1

L=lecount/wordcount*100
S=sencount/wordcount*100
index=L*0.0588-0.296*S-15.8

ans=round(index)
#'''print(sencount)
#print(lecount)
#print(wordcount)
#print (index)
#print (ans)
if ans <1 :
    print("Before Grade 1")

elif ans >16 :
    print("Grade 16+")

else :
    print(f"Grade {ans}")
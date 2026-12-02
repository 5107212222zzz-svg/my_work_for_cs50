#help from ai :
#这里再次询问都忘了
from cs50 import get_float
cash=get_float("Change :")
while cash<0:
    print("Try again !")
    cash=get_float("Change :")
count=0
cash=int(round(cash*100))
count=cash//25
cash=cash%25
count+=cash//10
cash=cash%10
count=count+cash//5+cash%5
print(count)


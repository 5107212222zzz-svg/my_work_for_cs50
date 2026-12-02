#刚开始学py也没有那么容易吗，特别是这个涉及到文件
#以及各种for in with 关键字，还有字典的
#中括号和花括号wwww
#help from ai :
#不知道为什么小黄鸭突然就宕机了
#主要在于疏通了，字典的写法，以及和数据库对比写循环
#感觉基本上都是ai写的，我真艹了
import csv
import sys

def main():
    if len(sys.argv)!=3:
        print("User : py dna.py *.csv *.txt")
        exit()

    with open(sys.argv[1]) as database :
        reader=csv.DictReader(database)
        d={}
        with open(sys.argv[2]) as sequences :
            text=sequences.read()
            for sequ in reader.fieldnames[1:] :
                num=longest_match(text, sequ)
                d[sequ]=num
                for row in reader :
                    is_match=True 
                    for str_name in d:
                        if d[str_name]!=int(row[str_name]) :
                            is_match=False
                            break
                    if is_match :
                        print(row["name"]) 
                        return
    print ("No Match")
    return       


def longest_match(sequence, subsequence):
    """Returns length of longest run of subsequence in sequence."""

    # Initialize variables
    longest_run = 0
    subsequence_length = len(subsequence)
    sequence_length = len(sequence)

    # Check each character in sequence for most consecutive runs of subsequence
    for i in range(sequence_length):

        # Initialize count of consecutive runs
        count = 0

        # Check for a subsequence match in a "substring" (a subset of characters) within sequence
        # If a match, move substring to next potential match in sequence
        # Continue moving substring and checking for matches until out of consecutive matches
        while True:

            # Adjust substring start and end
            start = i + count * subsequence_length
            end = start + subsequence_length

            # If there is a match in the substring
            if sequence[start:end] == subsequence:
                count += 1
            
            # If there is no match in the substring
            else:
                break
        
        # Update most consecutive matches found
        longest_run = max(longest_run, count)

    # After checking for runs at each character in sequence, return longest run found
    return longest_run

if __name__=="__main__":
    main()

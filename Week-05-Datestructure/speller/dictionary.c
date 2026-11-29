/*main file ：dictionary.c
NAME: Robin Zhang
help from ai ：CS50 duck:引导我写完函数
千问：找出我的段错误bug，我把wordcopy的容量写成指针woed的大写了;我的load函数
都没有理解题目意思是有感file的操作，这方面没学好ww；
将我的垃圾hash算法给批完了，我这个算前三个字母和者的炸了
这个滚动hash就利用了权重的不同，第一个字母权重最大nb*/
#include <ctype.h>
#include <stdbool.h>
#include <stddef.h>
#include <string.h>
#include <stdlib.h>
#include <stdio.h>
#include "dictionary.h"
unsigned int count=0;
// Represents a node in a hash table
typedef struct node
{
    char word[LENGTH + 1];
    struct node *next;
} node;

// TODO: Choose number of buckets in hash table
//这里我选的是前三个字母之和，没必要省一点空间
const unsigned int N = 143093;

// Hash table
node *table[N] ={NULL};

// Returns true if word is in dictionary, else false
bool check(const char *word)
{
    char wordcopy[LENGTH+1];
    int i=0;
    while(word[i]!='\0')
    {
        if(word[i]=='\'')
        {
            wordcopy[i]='\'';
            i++;
            continue;
        }
        if(word[i]>='A'&&word[i]<='Z')
        {
            wordcopy[i]=(char)(word[i]+32);
        }
        else
        {
            wordcopy[i]=word[i];
        }
        i++;
    }
    wordcopy[i]='\0';
    int index=hash(wordcopy);
    node*temp=table[index];
    while(temp!=NULL)
    {
        if(!strcmp(wordcopy,temp->word))
        {
            return true;
        }
        temp=temp->next;
    }
    return false;
}

// Hashes word to a number
unsigned int hash(const char *word)
{
    unsigned int sum=0;
    int i=0;
    while(word[i]!='\0'&&i<LENGTH+1)
    {
        sum=sum*31+(int)word[i];
        i++;
    }
    return sum%N;
}

// Loads dictionary into memory, returning true if successful, else false
bool load(const char *dictionary)
{

    FILE*file=fopen(dictionary,"r");
    char word[LENGTH+1];
    if(file==NULL)
    {
        return false;
    }
    while(fscanf(file,"%s",word)!=EOF)
    {
        node*n=malloc(sizeof(node));
        if(n==NULL)
        {
            fclose(file);
            unload();
            return false;
        }
        strcpy(n->word,word);
       unsigned int index=hash(word);
        n->next=table[index];
        table[index]=n;
        count++;
    }
    fclose(file);
    return true;
}

// Returns number of words in dictionary if loaded, else 0 if not yet loaded
unsigned int size(void)
{
    return count;
}

// Unloads dictionary from memory, returning true if successful, else false
bool unload(void)
{
    for(int i=0;i<N;i++)
    {
       while(table[i]!=NULL)
       {
        node* temp=table[i]->next;
        free(table[i]);
        table[i]=temp;
       }
    }
    count=0;
    return true;
}

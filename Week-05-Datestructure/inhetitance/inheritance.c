/*先总结一下信息
第一步先生成家族树，由最年青一代往下推
这里的n代包含自己，于是n==1的时候就是base
每个person包含血型和两个父母最后的老人
的parents指向NULL
创造函数返回的是根节点，用递推
先写creat和random*/




// Simulate genetic inheritance of blood type
#define _DEFAULT_SOURCE
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

// Each person has two parents and two alleles
typedef struct person
{
    struct person *parents[2];
    char alleles[2];
} person;

const int GENERATIONS = 3;
const int INDENT_LENGTH = 4;

person *create_family(int generations);
void print_family(person *p, int generation);
void free_family(person *p);
char random_allele();

int main(void)
{
    // Seed random number generator
    srand(time(0));
    // Create a new family with three generations
    person *p = create_family(GENERATIONS);
    // Print family tree of blood types
    print_family(p, 0);
    // Free memory
    free_family(p);
}

// Create a new individual with `generations`
person *create_family(int generations)
{

    person *younger =malloc(sizeof(person));
    if(younger==NULL){
        printf("younger GET A NULL");
        exit(1);
    }

    // If there are still generations left to create
    if (generations > 1)
    {
        // Create two new parents for current person by recursively calling create_family
        person *parent0 = create_family(generations - 1);
        person *parent1 = create_family(generations - 1);

        younger->parents[0]=parent0;
        younger->parents[1]=parent1;
        younger->alleles[0]=parent0->alleles[rand()%2];
        younger->alleles[1]=parent1->alleles[rand()%2];     
    }

    // If there are no generations left to create
    else
    {
        younger->parents[0]=younger->parents[1]=NULL;
        younger->alleles[0]=random_allele();
        younger->alleles[1]=random_allele();
    }

  return younger;
}

// Free `p` and all ancestors of `p`.
void free_family(person *p)
{
    if(p==NULL){
        return;
    }
    free_family(p->parents[0]);
    free_family(p->parents[1]);
    free(p);
}

// Print each family member and their alleles.
void print_family(person *p, int generation)
{
    // Handle base case
    if (p == NULL)
    {
        return;
    }

    // Print indentation
    for (int i = 0; i < generation * INDENT_LENGTH; i++)
    {
        printf(" ");
    }

    // Print person
    if (generation == 0)
    {
        printf("Child (Generation %i): blood type %c%c\n", generation, p->alleles[0], p->alleles[1]);
    }
    else if (generation == 1)
    {
        printf("Parent (Generation %i): blood type %c%c\n", generation, p->alleles[0], p->alleles[1]);
    }
    else
    {
        for (int i = 0; i < generation - 2; i++)
        {
            printf("Great-");
        }
        printf("Grandparent (Generation %i): blood type %c%c\n", generation, p->alleles[0], p->alleles[1]);
    }

    // Print parents of current generation
    print_family(p->parents[0], generation + 1);
    print_family(p->parents[1], generation + 1);
}

// Randomly chooses a blood type allele.
char random_allele()
{
    int r = rand() % 3;
    if (r == 0)
    {
        return 'A';
    }
    else if (r == 1)
    {
        return 'B';
    }
    else
    {
        return 'O';
    }
}

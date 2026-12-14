#include <stdio.h>
#include <stdlib.h>

typedef struct Node {
    int data;
    struct Node* next;
} Node;

void insertNode(Node** head, int value) {
    Node* newNode = (Node*)malloc(sizeof(Node));
    if (!newNode) {
        return;
    }
    newNode->data = value;
    newNode->next = *head;
    *head = newNode;
}

void printList(const Node* head) {
    const Node* current = head;
    while (current != NULL) {
        printf("%d -> ", current->data);
        current = current->next;
    }
    printf("NULL\n");
}

void freeList(Node* head) {
    while (head != NULL) {
        Node* temp = head;
        head = head->next;
        free(temp);
    }
}

int main(void) {
    Node* head = NULL;
    insertNode(&head, 30);
    insertNode(&head, 20);
    insertNode(&head, 10);

    printList(head);
    freeList(head);
    return 0;
}

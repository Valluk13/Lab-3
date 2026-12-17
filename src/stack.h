#ifndef STACK_H
#define STACK_H

typedef enum {
    STACK_OK = 0,
    STACK_ERR_NULL,     // Передан нулевой указатель (NULL)
    STACK_ERR_ALLOC,    // Ошибка выделения динамической памяти
    STACK_ERR_EMPTY     // Стек пуст
} StackStatus;

typedef struct Stack Stack;

// Память
Stack *stack_create(void);
void stack_free(Stack *st);

// Перевод кода ошибки в читаемый текст
const char *stack_status_to_string(StackStatus status);

// Базовые операции стека (только через вершину)
StackStatus stack_push(Stack *st, int value);
StackStatus stack_pop(Stack *st, int *out_val);
StackStatus stack_peek(const Stack *st, int *out_val);
int stack_is_empty(const Stack *st);
int stack_size(const Stack *st);

#endif


.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
    push {r4, r5, r6, lr}

    // Вхідні значення
    mov r0, #7      // a = 7
    mov r1, #2      // b = 2
    mov r2, #3      // c = 3

    // 1. Побітове І: (a & b)
    and r3, r0, r1

    // 2. Логічний зсув вправо: (a & b) >> 1
    lsr r3, r3, #1

    // 3. Обчислення факторіалу c!
    mov r5, #1
    mov r4, r2

    cmp r4, #1
    ble fact_done

fact_loop:
    mul r5, r5, r4
    subs r4, r4, #1
    bgt fact_loop

fact_done:
    // 4. Фінальний результат: ((a & b) >> 1) + c!
    add r0, r3, r5

    pop {r4, r5, r6, pc}

.size lab1, .-lab1

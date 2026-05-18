.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global reset_handler

/* Таблиця векторів: SP і reset */
.type vtable, %object
vtable:
  .word __stack_start // Адреса вершини стека
  .word __hard_reset__+1 // Перехід до reset у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // Завантажити адресу стека
  mov sp, r0 // Оновити значення SP
  b __hard_reset__ // Залишатися у циклі

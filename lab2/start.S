.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
  .word __stack_start // Початкове значення SP
  .word __hard_reset__+1 // Адреса обробника Reset
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // Завантажити верхівку стека
  mov sp, r0 // Ініціалізувати SP

  bl lab1 // Виклик основної функції

hang:
  b hang // Нескінченний цикл
.size __hard_reset__, .-__hard_reset__

.syntax unified
.cpu cortex-m4
.thumb

.global lab1
.type lab1, %function

lab1:
  push {r4, r5, r6, r7, lr} // Зберегти робочі регістри

  movs r0, #13 // a
  movs r1, #9 // b
  movs r2, #4 // c

  adds r3, r0, r1 // r3 = a + b
  lsrs r3, r3, #1 // r3 = (a + b) / 2

  movs r4, #1 // r4 = factorial
  movs r5, r2 // r5 = c

fact_loop:
  cmp  r5, #1 // Перевірити завершення циклу
  ble  fact_done // Якщо c <= 1, завершити
  mul  r4, r4, r5 // factorial *= поточне значення
  subs r5, r5, #1 // Зменшити лічильник
  b    fact_loop // Повторити цикл

fact_done:
  adds r0, r3, r4 // r0 = (a + b)/2 + c!

  pop  {r4, r5, r6, r7, pc} // Повернутися з функції
.size lab1, .-lab1

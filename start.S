.syntax unified
.cpu cortex-m4
.thumb

.global vtable
.global __hard_reset__

.type vtable, %object
.type __hard_reset__, %function

vtable:
  .word __stack_start // початкове значення SP
  .word __hard_reset__+1 // адреса Reset у Thumb
.size vtable, .-vtable

__hard_reset__:
  ldr r0, =__stack_start // завантаження вершини стеку
  mov sp, r0 // ініціалізація SP

  bl lab1 // виклик основної функції

hang:
  b hang // нескінченне очікування
.size __hard_reset__, .-__hard_reset__

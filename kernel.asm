; kernel.asm
; Copyright (C) 2026.3.2 TOP WAYE topwaye@hotmail.com
; 8086 Operating System
; 1. Send a high-level signal to the transistor circuit, which is like pressing the external device's button.  
; 2. Shut down the CPU to wait for the external device to finish its task.  
; 3. The external device completes its task and triggers a CPU interrupt.  
; 4. The CPU is activated, resumes running, and gets the result data from the external device.

int_66:
    in ax, 7h
    iret

start:
    mov ax, 1
    out 7h, ax
    hlt
    mov dx, ax

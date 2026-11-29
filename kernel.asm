; kernel.asm
; Copyright (C) 2026.3.2 TOP WAYE topwaye@hotmail.com
; 8086 Operating System
; 1. The CPU supplies power to a pin connected to an external device, just like pressing a button on the external device.
; 2. Shut down the CPU to wait for the external device to finish its task.
; 3. The external device completes its task and triggers a CPU interrupt.
; 4. The CPU is activated, resumes running, and gets the result data from the external device.

int66:                ; 3
    in ax, 7h
    iret

start:
    mov ax, 1
    out 7h, ax        ; 1
    hlt               ; 2
    mov dx, ax        ; 4

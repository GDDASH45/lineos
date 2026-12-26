BITS 16
ORG 0x7C00

start:
    cli
    xor ax, ax
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00
    sti

    mov [boot_drive], dl

    mov si, msg_loading
    call print

    mov ah, 0x02
    mov al, 2
    mov ch, 0
    mov cl, 2
    mov dh, 0
    mov dl, [boot_drive]
    mov bx, 0x8000
    int 0x13
    jc disk_error

    jmp 0x0000:0x8000

disk_error:
    mov si, msg_error
    call print

.halt:
    cli
    hlt
    jmp .halt

print:
    lodsb
    test al, al
    jz .done

    mov ah, 0x0E
    mov bh, 0
    int 0x10
    jmp print

.done:
    ret

boot_drive:
    db 0

msg_loading:
    db 'LineOS: Loading Stage 2...', 13, 10, 0

msg_error:
    db 'LineOS: Disk read error!', 13, 10, 0

times 510 - ($ - $$) db 0
dw 0xAA55

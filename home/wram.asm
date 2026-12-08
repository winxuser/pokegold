; Read a byte from banked WRAM.
; a = WRAM bank
; hl = address
; Returns a = value
; Caller must disable interrupts.

PUSHS
SECTION "Banked WRAM Operations", ROMX

GetFarWRAMByte::
	ldh [rSVBK], a
	ld a, [hl]
	ld b, a
	ld a, 1
	ldh [rSVBK], a
	ld a, b
	ret

; Write a byte to banked WRAM.
; a = WRAM bank
; hl = address
; b = value
; Caller must disable interrupts.

SetFarWRAMByte::
	ldh [rSVBK], a
	ld [hl], b
	ld a, 1
	ldh [rSVBK], a
	ret

; a = WRAM bank
; hl = destination address
; bc = number of bytes
; d = fill value
; Interrupts must be disabled.

FarWRAMByteFill::
	ldh [rSVBK], a

.loop
	ld a, b
	or c
	jr z, .done

	ld a, d
	ld [hli], a
	dec bc
	jr .loop

.done
	ld a, 1
	ldh [rSVBK], a
	ret

; a = destination WRAM bank
; hl = source in WRAM0
; de = destination in WRAMX
; bc = number of bytes
; Interrupts must be disabled.

CopyToFarWRAM::
	ldh [rSVBK], a

.loop
	ld a, b
	or c
	jr z, .done

	ld a, [hli]
	ld [de], a
	inc de
	dec bc
	jr .loop

.done
	ld a, 1
	ldh [rSVBK], a
	ret

; a = source WRAM bank
; hl = source in WRAMX
; de = destination in WRAM0
; bc = number of bytes
; Interrupts must be disabled.

CopyFromFarWRAM::
	jp CopyToFarWRAM

POPS

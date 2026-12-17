






    push hl

    ;                       C B - маска  ... ???
    ;                       E D - строка символа (уже сдвинута)
    ;ld hl,(ScrAddrTmp)     HL - текущий адрес в экранной области
    ld a,c ;            (Mask)
    and (hl)
    or e   ; 1й байт символа
    ld (hl),a
    ; тут второй байт оброботываим
    inc l
    ld a,l ; мл.байт адр.
    and %11111 ; 0..31
    jr z,.cross_edge ; перешло на след.строку
    ld a,b ;            (Mask+1)
    and (hl)
    or d   ; 2й
    ld (hl),a	     ; L I N E   D R A W   E N D



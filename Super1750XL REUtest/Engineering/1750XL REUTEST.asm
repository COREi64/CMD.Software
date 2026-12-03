; 1750XL REUTEST - standalone annotated PRG reconstruction
; Commodore 64 load address $0801. Decimal BASIC line numbers are in comments.
; 64tass --cbm-prg -o "1750XL REUTEST.prg" "1750XL REUTEST.asm"
; The bytes after .logical use the addresses in the engineering manual.
* = $0801
; 5 print"{clr}{wht}":poke53280,0:poke53281,0:ifpeek(65533)=255thenslow:ifpeek(215)=128thenwindow20,0,59,24
    .byte $47,$08,$05,$00,$99,$22,$93,$05,$22,$3a,$97,$35,$33,$32,$38,$30
    .byte $2c,$30,$3a,$97,$35,$33,$32,$38,$31,$2c,$30,$3a,$8b,$c2,$28,$36
    .byte $35,$35,$33,$33,$29,$b2,$32,$35,$35,$a7,$fe,$26,$3a,$8b,$c2,$28
    .byte $32,$31,$35,$29,$b2,$31,$32,$38,$a7,$fe,$1a,$32,$30,$2c,$30,$2c
    .byte $35,$39,$2c,$32,$34,$00
; 10 print chr$(14)"{clr}        CMD Super1750XL REU Test"
    .byte $76,$08,$0a,$00,$99,$20,$c7,$28,$31,$34,$29,$22,$93,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$c3,$cd,$c4,$20,$d3,$55,$50,$45,$52,$31,$37
    .byte $35,$30,$d8,$cc,$20,$d2,$c5,$d5,$20,$d4,$45,$53,$54,$22,$00
; 20 print"{lblu} (c) 1997 CMD, Improved 2026 by COREi64
    .byte $a5,$08,$14,$00,$99,$22,$9a,$20,$28,$43,$29,$20,$31,$39,$39,$37
    .byte $20,$c3,$cd,$c4,$2c,$20,$c9,$4d,$50,$52,$4f,$56,$45,$44,$20,$32
    .byte $30,$32,$36,$20,$42,$59,$20,$c3,$cf,$d2,$c5,$49,$36,$34,$00
; 22 print"{grn} {SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{yel}"
    .byte $d6,$08,$16,$00,$99,$22,$1e,$20,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0
    .byte $c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0
    .byte $c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$9e,$22
    .byte $00
; 24 sa=peek(174)+peek(175)*256-3
    .byte $f1,$08,$18,$00,$53,$41,$b2,$c2,$28,$31,$37,$34,$29,$aa,$c2,$28
    .byte $31,$37,$35,$29,$ac,$32,$35,$36,$ab,$33,$00
; 25 ifsa<12288thensys sa:goto30
    .byte $08,$09,$19,$00,$8b,$53,$41,$b3,$31,$32,$32,$38,$38,$a7,$9e,$20
    .byte $53,$41,$3a,$89,$33,$30,$00
; 26 ifpeek(sa-3930)=0thensys sa:pokesa-3930,1
    .byte $2a,$09,$1a,$00,$8b,$c2,$28,$53,$41,$ab,$33,$39,$33,$30,$29,$b2
    .byte $30,$a7,$9e,$20,$53,$41,$3a,$97,$53,$41,$ab,$33,$39,$33,$30,$2c
    .byte $31,$00
; 30 ml=3*4096:sb=250
    .byte $3f,$09,$1e,$00,$4d,$4c,$b2,$33,$ac,$34,$30,$39,$36,$3a,$53,$42
    .byte $b2,$32,$35,$30,$00
; 32 h$="0123456789abcdef"
    .byte $59,$09,$20,$00,$48,$24,$b2,$22,$30,$31,$32,$33,$34,$35,$36,$37
    .byte $38,$39,$41,$42,$43,$44,$45,$46,$22,$00
; 40 sys ml:ifpeek(sb)<>0then1000
    .byte $71,$09,$28,$00,$9e,$20,$4d,$4c,$3a,$8b,$c2,$28,$53,$42,$29,$b3
    .byte $b1,$30,$a7,$31,$30,$30,$30,$00
; 42 ifabs((peek(53433)and128)=128)=0then1140
    .byte $93,$09,$2a,$00,$8b,$b6,$28,$28,$c2,$28,$35,$33,$34,$33,$33,$29
    .byte $af,$31,$32,$38,$29,$b2,$31,$32,$38,$29,$b2,$30,$a7,$31,$31,$34
    .byte $30,$00
; 50 :
    .byte $99,$09,$32,$00,$3a,$00
; 52 gosub1200
    .byte $a3,$09,$34,$00,$8d,$31,$32,$30,$30,$00
; 60 sys ml+3:sz=peek(sb)*64:gosub1100
    .byte $c0,$09,$3c,$00,$9e,$20,$4d,$4c,$aa,$33,$3a,$53,$5a,$b2,$c2,$28
    .byte $53,$42,$29,$ac,$36,$34,$3a,$8d,$31,$31,$30,$30,$00
; 70 sys14437
    .byte $cb,$09,$46,$00,$9e,$31,$34,$34,$33,$37,$00
; 80 print"{cyn} Testing Computer Buffer Memory: ";
    .byte $f6,$09,$50,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c3,$4f,$4d,$50,$55,$54,$45,$52,$20,$c2,$55,$46,$46,$45,$52,$20
    .byte $cd,$45,$4d,$4f,$52,$59,$3a,$20,$22,$3b,$00
; 90 sys ml+6:ifpeek(sb)<>0andpeek(sb)<>255then1400
    .byte $1b,$0a,$5a,$00,$9e,$20,$4d,$4c,$aa,$36,$3a,$8b,$c2,$28,$53,$42
    .byte $29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35,$a7
    .byte $31,$34,$30,$30,$00
; 92 gosub1900
    .byte $25,$0a,$5c,$00,$8d,$31,$39,$30,$30,$00
; 93 :
    .byte $2b,$0a,$5d,$00,$3a,$00
; 100 print"{cyn} Testing Block/Page Addressing : ";
    .byte $56,$0a,$64,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c2,$4c,$4f,$43,$4b,$2f,$d0,$41,$47,$45,$20,$c1,$44,$44,$52,$45
    .byte $53,$53,$49,$4e,$47,$20,$3a,$20,$22,$3b,$00
; 110 sys ml+9:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $7b,$0a,$6e,$00,$9e,$20,$4d,$4c,$aa,$39,$3a,$8b,$c2,$28,$53,$42
    .byte $29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35,$a7
    .byte $31,$35,$30,$30,$00
; 120 gosub1900
    .byte $85,$0a,$78,$00,$8d,$31,$39,$30,$30,$00
; 122 :
    .byte $8b,$0a,$7a,$00,$3a,$00
; 130 print"{cyn} Testing Byte Addressing       : ";
    .byte $b6,$0a,$82,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c2,$59,$54,$45,$20,$c1,$44,$44,$52,$45,$53,$53,$49,$4e,$47,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$00
; 140 sys ml+12:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $dc,$0a,$8c,$00,$9e,$20,$4d,$4c,$aa,$31,$32,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35
    .byte $a7,$31,$35,$30,$30,$00
; 142 gosub1900
    .byte $e6,$0a,$8e,$00,$8d,$31,$39,$30,$30,$00
; 149 :
    .byte $ec,$0a,$95,$00,$3a,$00
; 150 print"{cyn} Testing Interrupt Register    : ";
    .byte $17,$0b,$96,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c9,$4e,$54,$45,$52,$52,$55,$50,$54,$20,$d2,$45,$47,$49,$53,$54
    .byte $45,$52,$20,$20,$20,$20,$3a,$20,$22,$3b,$00
; 152 sys ml+18:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $3d,$0b,$98,$00,$9e,$20,$4d,$4c,$aa,$31,$38,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35
    .byte $a7,$31,$35,$30,$30,$00
; 154 gosub1900
    .byte $47,$0b,$9a,$00,$8d,$31,$39,$30,$30,$00
; 159 :
    .byte $4d,$0b,$9f,$00,$3a,$00
; 160 print"{cyn} Testing Address Control       : ";
    .byte $78,$0b,$a0,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c1,$44,$44,$52,$45,$53,$53,$20,$c3,$4f,$4e,$54,$52,$4f,$4c,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$00
; 166 sys ml+21:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $9e,$0b,$a6,$00,$9e,$20,$4d,$4c,$aa,$32,$31,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35
    .byte $a7,$31,$35,$30,$30,$00
; 168 gosub1900
    .byte $a8,$0b,$a8,$00,$8d,$31,$39,$30,$30,$00
; 169 :
    .byte $ae,$0b,$a9,$00,$3a,$00
; 170 print"{cyn} Testing $FF00 Option          : ";
    .byte $d9,$0b,$aa,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $24,$c6,$c6,$30,$30,$20,$cf,$50,$54,$49,$4f,$4e,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$00
; 176 sys ml+24:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $ff,$0b,$b0,$00,$9e,$20,$4d,$4c,$aa,$32,$34,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35
    .byte $a7,$31,$35,$30,$30,$00
; 178 gosub1900
    .byte $09,$0c,$b2,$00,$8d,$31,$39,$30,$30,$00
; 179 :
    .byte $0f,$0c,$b3,$00,$3a,$00
; 180 print"{cyn} Testing CBR Refresh Integrity : ";
    .byte $3a,$0c,$b4,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c3,$c2,$d2,$20,$d2,$45,$46,$52,$45,$53,$48,$20,$c9,$4e,$54,$45
    .byte $47,$52,$49,$54,$59,$20,$3a,$20,$22,$3b,$00
; 181 pokesb,170:sys ml+27
    .byte $4e,$0c,$b5,$00,$97,$53,$42,$2c,$31,$37,$30,$3a,$9e,$20,$4d,$4c
    .byte $aa,$32,$37,$00
; 182 ifpeek(sb)=255then186
    .byte $61,$0c,$b6,$00,$8b,$c2,$28,$53,$42,$29,$b2,$32,$35,$35,$a7,$31
    .byte $38,$36,$00
; 183 ifpeek(sb)<>0then1500
    .byte $74,$0c,$b7,$00,$8b,$c2,$28,$53,$42,$29,$b3,$b1,$30,$a7,$31,$35
    .byte $30,$30,$00
; 184 gosub1850:ifpeek(sb)=255then186
    .byte $8d,$0c,$b8,$00,$8d,$31,$38,$35,$30,$3a,$8b,$c2,$28,$53,$42,$29
    .byte $b2,$32,$35,$35,$a7,$31,$38,$36,$00
; 185 sys ml+30:ifpeek(sb)<>0andpeek(sb)<>255then1500
    .byte $b3,$0c,$b9,$00,$9e,$20,$4d,$4c,$aa,$33,$30,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35
    .byte $a7,$31,$35,$30,$30,$00
; 186 gosub1900
    .byte $bd,$0c,$ba,$00,$8d,$31,$39,$30,$30,$00
; 187 :
    .byte $c3,$0c,$bb,$00,$3a,$00
; 190 print"{cyn} Testing Bit Fill Pattern      : ";
    .byte $ee,$0c,$be,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $c2,$49,$54,$20,$c6,$49,$4c,$4c,$20,$d0,$41,$54,$54,$45,$52,$4e
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$00
; 191 fori=0to255 step 17:pokesb,i
    .byte $06,$0d,$bf,$00,$81,$49,$b2,$30,$a4,$32,$35,$35,$20,$a9,$20,$31
    .byte $37,$3a,$97,$53,$42,$2c,$49,$00
; 192 ln$=mid$(h$,(iand15)+1,1):hn$=mid$(h$,int(i/16)+1,1)
    .byte $35,$0d,$c0,$00,$4c,$4e,$24,$b2,$ca,$28,$48,$24,$2c,$28,$49,$af
    .byte $31,$35,$29,$aa,$31,$2c,$31,$29,$3a,$48,$4e,$24,$b2,$ca,$28,$48
    .byte $24,$2c,$b5,$28,$49,$ad,$31,$36,$29,$aa,$31,$2c,$31,$29,$00
; 193 print"{left}{left}{left}{left}{left}{left}{left}("hn$ln$") : ";
    .byte $52,$0d,$c1,$00,$99,$22,$9d,$9d,$9d,$9d,$9d,$9d,$9d,$28,$22,$48
    .byte $4e,$24,$4c,$4e,$24,$22,$29,$20,$3a,$20,$22,$3b,$00
; 194 sys ml+15:ifpeek(sb)=255theni=255:goto195
    .byte $74,$0d,$c2,$00,$9e,$20,$4d,$4c,$aa,$31,$35,$3a,$8b,$c2,$28,$53
    .byte $42,$29,$b2,$32,$35,$35,$a7,$49,$b2,$32,$35,$35,$3a,$89,$31,$39
    .byte $35,$00
; 195 if(peek(sb)and127)<>0andpeek(sb)<>255then1500
    .byte $98,$0d,$c3,$00,$8b,$28,$c2,$28,$53,$42,$29,$af,$31,$32,$37,$29
    .byte $b3,$b1,$30,$af,$c2,$28,$53,$42,$29,$b3,$b1,$32,$35,$35,$a7,$31
    .byte $35,$30,$30,$00
; 196 next:gosub1900
    .byte $a4,$0d,$c4,$00,$82,$3a,$8d,$31,$39,$30,$30,$00
; 197 :
    .byte $aa,$0d,$c5,$00,$3a,$00
; 198 print"{cyn} Testing Walking 1s            : ";:w=0:gosub1700
    .byte $df,$0d,$c6,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $d7,$41,$4c,$4b,$49,$4e,$47,$20,$31,$53,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$3a,$57,$b2,$30,$3a,$8d
    .byte $31,$37,$30,$30,$00
; 199 print"{cyn} Testing Walking 0s            : ";:w=1:gosub1700:gosub1800
    .byte $1a,$0e,$c7,$00,$99,$22,$9f,$20,$d4,$45,$53,$54,$49,$4e,$47,$20
    .byte $d7,$41,$4c,$4b,$49,$4e,$47,$20,$30,$53,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$3a,$57,$b2,$31,$3a,$8d
    .byte $31,$37,$30,$30,$3a,$8d,$31,$38,$30,$30,$00
; 200 sys14441:ifbpthenprint"{down}{yel} Completed with bypassed tests.":goto900
    .byte $53,$0e,$c8,$00,$9e,$31,$34,$34,$34,$31,$3a,$8b,$42,$50,$a7,$99
    .byte $22,$11,$9e,$20,$c3,$4f,$4d,$50,$4c,$45,$54,$45,$44,$20,$57,$49
    .byte $54,$48,$20,$42,$59,$50,$41,$53,$53,$45,$44,$20,$54,$45,$53,$54
    .byte $53,$2e,$22,$3a,$89,$39,$30,$30,$00
; 201 print"{down}{yel} Test Successful! No Errors Encountered"
    .byte $84,$0e,$c9,$00,$99,$22,$11,$9e,$20,$d4,$45,$53,$54,$20,$d3,$55
    .byte $43,$43,$45,$53,$53,$46,$55,$4c,$21,$20,$ce,$4f,$20,$c5,$52,$52
    .byte $4f,$52,$53,$20,$c5,$4e,$43,$4f,$55,$4e,$54,$45,$52,$45,$44,$22
    .byte $00
; 900 goto1600
    .byte $8e,$0e,$84,$03,$89,$31,$36,$30,$30,$00
; 999 :
    .byte $94,$0e,$e7,$03,$3a,$00
; 1000 print"{home}{down}{down}{down}{yel} REU not found! Possible bad connection"
    .byte $c8,$0e,$e8,$03,$99,$22,$13,$11,$11,$11,$9e,$20,$d2,$c5,$d5,$20
    .byte $4e,$4f,$54,$20,$46,$4f,$55,$4e,$44,$21,$20,$d0,$4f,$53,$53,$49
    .byte $42,$4c,$45,$20,$42,$41,$44,$20,$43,$4f,$4e,$4e,$45,$43,$54,$49
    .byte $4f,$4e,$22,$00
; 1010 print" or faulty computer."
    .byte $e4,$0e,$f2,$03,$99,$22,$20,$4f,$52,$20,$46,$41,$55,$4c,$54,$59
    .byte $20,$43,$4f,$4d,$50,$55,$54,$45,$52,$2e,$22,$00
; 1020 goto1600
    .byte $ee,$0e,$fc,$03,$89,$31,$36,$30,$30,$00
; 1099 :
    .byte $f4,$0e,$4b,$04,$3a,$00
; 1100 print"{home}{down}{down}{down}{yel} REU Capacity:{wht}";
    .byte $11,$0f,$4c,$04,$99,$22,$13,$11,$11,$11,$9e,$20,$d2,$c5,$d5,$20
    .byte $c3,$41,$50,$41,$43,$49,$54,$59,$3a,$05,$22,$3b,$00
; 1105 ifsz=0thensz=16384
    .byte $24,$0f,$51,$04,$8b,$53,$5a,$b2,$30,$a7,$53,$5a,$b2,$31,$36,$33
    .byte $38,$34,$00
; 1110 ifsz<1024thenprintsz"{left}K"
    .byte $39,$0f,$56,$04,$8b,$53,$5a,$b3,$31,$30,$32,$34,$a7,$99,$53,$5a
    .byte $22,$9d,$cb,$22,$00
; 1120 ifsz>1023thenprint(sz/1024)"{left}MB"
    .byte $56,$0f,$60,$04,$8b,$53,$5a,$b1,$31,$30,$32,$33,$a7,$99,$28,$53
    .byte $5a,$ad,$31,$30,$32,$34,$29,$22,$9d,$cd,$c2,$22,$00
; 1122 print"{down}{grn} {SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}{SHIFT-*}"
    .byte $87,$0f,$62,$04,$99,$22,$11,$1e,$20,$c0,$c0,$c0,$c0,$c0,$c0,$c0
    .byte $c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0
    .byte $c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$c0,$22
    .byte $00
; 1130 return
    .byte $8d,$0f,$6a,$04,$8e,$00
; 1139 :
    .byte $93,$0f,$73,$04,$3a,$00
; 1140 print"{home}{down}{down}{down}{yel} WARNING: CMD SuperCPU found! Please"
    .byte $c4,$0f,$74,$04,$99,$22,$13,$11,$11,$11,$9e,$20,$d7,$c1,$d2,$ce
    .byte $c9,$ce,$c7,$3a,$20,$c3,$cd,$c4,$20,$d3,$55,$50,$45,$52,$c3,$d0
    .byte $d5,$20,$46,$4f,$55,$4e,$44,$21,$20,$d0,$4c,$45,$41,$53,$45,$22
    .byte $00
; 1150 print" disable it and run the test again!"
    .byte $ef,$0f,$7e,$04,$99,$22,$20,$44,$49,$53,$41,$42,$4c,$45,$20,$49
    .byte $54,$20,$41,$4e,$44,$20,$52,$55,$4e,$20,$54,$48,$45,$20,$54,$45
    .byte $53,$54,$20,$41,$47,$41,$49,$4e,$21,$22,$00
; 1160 goto1600
    .byte $f9,$0f,$88,$04,$89,$31,$36,$30,$30,$00
; 1169 :
    .byte $ff,$0f,$91,$04,$3a,$00
; 1199 :
    .byte $05,$10,$af,$04,$3a,$00
; 1200 print"{home}{down}{down}{down}{yel} WARNING: All data currently in the REU"
    .byte $39,$10,$b0,$04,$99,$22,$13,$11,$11,$11,$9e,$20,$d7,$c1,$d2,$ce
    .byte $c9,$ce,$c7,$3a,$20,$c1,$4c,$4c,$20,$44,$41,$54,$41,$20,$43,$55
    .byte $52,$52,$45,$4e,$54,$4c,$59,$20,$49,$4e,$20,$54,$48,$45,$20,$d2
    .byte $c5,$d5,$22,$00
; 1210 print" will be erased. Continue (Y/N)?"
    .byte $61,$10,$ba,$04,$99,$22,$20,$57,$49,$4c,$4c,$20,$42,$45,$20,$45
    .byte $52,$41,$53,$45,$44,$2e,$20,$c3,$4f,$4e,$54,$49,$4e,$55,$45,$20
    .byte $28,$d9,$2f,$ce,$29,$3f,$22,$00
; 1220 geta$:ifa$=""then1220
    .byte $75,$10,$c4,$04,$a1,$41,$24,$3a,$8b,$41,$24,$b2,$22,$22,$a7,$31
    .byte $32,$32,$30,$00
; 1230 ifa$<>"y"thengoto1600
    .byte $88,$10,$ce,$04,$8b,$41,$24,$b3,$b1,$22,$59,$22,$a7,$89,$31,$36
    .byte $30,$30,$00
; 1240 print"{home}{down}{down}{down}                                       "
    .byte $bb,$10,$d8,$04,$99,$22,$13,$11,$11,$11,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$22,$00
; 1250 print"                                       "
    .byte $ea,$10,$e2,$04,$99,$22,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$22,$00
; 1260 return
    .byte $f0,$10,$ec,$04,$8e,$00
; 1299 :
    .byte $f6,$10,$13,$05,$3a,$00
; 1400 sys14441:print"{wht}Error!"
    .byte $0c,$11,$78,$05,$9e,$31,$34,$34,$34,$31,$3a,$99,$22,$05,$c5,$52
    .byte $52,$4f,$52,$21,$22,$00
; 1410 print"{down}{yel} Unreliable memory detected in your"
    .byte $39,$11,$82,$05,$99,$22,$11,$9e,$20,$d5,$4e,$52,$45,$4c,$49,$41
    .byte $42,$4c,$45,$20,$4d,$45,$4d,$4f,$52,$59,$20,$44,$45,$54,$45,$43
    .byte $54,$45,$44,$20,$49,$4e,$20,$59,$4f,$55,$52,$22,$00
; 1420 print" computer. Repairs may be necessary."
    .byte $65,$11,$8c,$05,$99,$22,$20,$43,$4f,$4d,$50,$55,$54,$45,$52,$2e
    .byte $20,$d2,$45,$50,$41,$49,$52,$53,$20,$4d,$41,$59,$20,$42,$45,$20
    .byte $4e,$45,$43,$45,$53,$53,$41,$52,$59,$2e,$22,$00
; 1430 print" If possible, try testing your REU on"
    .byte $92,$11,$96,$05,$99,$22,$20,$c9,$46,$20,$50,$4f,$53,$53,$49,$42
    .byte $4c,$45,$2c,$20,$54,$52,$59,$20,$54,$45,$53,$54,$49,$4e,$47,$20
    .byte $59,$4f,$55,$52,$20,$d2,$c5,$d5,$20,$4f,$4e,$22,$00
; 1440 print" another computer."
    .byte $ac,$11,$a0,$05,$99,$22,$20,$41,$4e,$4f,$54,$48,$45,$52,$20,$43
    .byte $4f,$4d,$50,$55,$54,$45,$52,$2e,$22,$00
; 1450 goto1600
    .byte $b6,$11,$aa,$05,$89,$31,$36,$30,$30,$00
; 1499 :
    .byte $bc,$11,$db,$05,$3a,$00
; 1500 sys14441:print"{wht}Error!"
    .byte $d2,$11,$dc,$05,$9e,$31,$34,$34,$34,$31,$3a,$99,$22,$05,$c5,$52
    .byte $52,$4f,$52,$21,$22,$00
; 1510 print"{down}{yel} There may be a poor connection between"
    .byte $03,$12,$e6,$05,$99,$22,$11,$9e,$20,$d4,$48,$45,$52,$45,$20,$4d
    .byte $41,$59,$20,$42,$45,$20,$41,$20,$50,$4f,$4f,$52,$20,$43,$4f,$4e
    .byte $4e,$45,$43,$54,$49,$4f,$4e,$20,$42,$45,$54,$57,$45,$45,$4e,$22
    .byte $00
; 1520 print" the REU and your computer, or your "
    .byte $2f,$12,$f0,$05,$99,$22,$20,$54,$48,$45,$20,$d2,$c5,$d5,$20,$41
    .byte $4e,$44,$20,$59,$4f,$55,$52,$20,$43,$4f,$4d,$50,$55,$54,$45,$52
    .byte $2c,$20,$4f,$52,$20,$59,$4f,$55,$52,$20,$22,$00
; 1530 print" computer may have a faulty component."
    .byte $5d,$12,$fa,$05,$99,$22,$20,$43,$4f,$4d,$50,$55,$54,$45,$52,$20
    .byte $4d,$41,$59,$20,$48,$41,$56,$45,$20,$41,$20,$46,$41,$55,$4c,$54
    .byte $59,$20,$43,$4f,$4d,$50,$4f,$4e,$45,$4e,$54,$2e,$22,$00
; 1540 print" Shut off your computer, remove the REU"
    .byte $8c,$12,$04,$06,$99,$22,$20,$d3,$48,$55,$54,$20,$4f,$46,$46,$20
    .byte $59,$4f,$55,$52,$20,$43,$4f,$4d,$50,$55,$54,$45,$52,$2c,$20,$52
    .byte $45,$4d,$4f,$56,$45,$20,$54,$48,$45,$20,$d2,$c5,$d5,$22,$00
; 1550 print" and check the cartridge port contacts."
    .byte $bb,$12,$0e,$06,$99,$22,$20,$41,$4e,$44,$20,$43,$48,$45,$43,$4b
    .byte $20,$54,$48,$45,$20,$43,$41,$52,$54,$52,$49,$44,$47,$45,$20,$50
    .byte $4f,$52,$54,$20,$43,$4f,$4e,$54,$41,$43,$54,$53,$2e,$22,$00
; 1560 print" If errors persist, your computer may"
    .byte $e8,$12,$18,$06,$99,$22,$20,$c9,$46,$20,$45,$52,$52,$4f,$52,$53
    .byte $20,$50,$45,$52,$53,$49,$53,$54,$2c,$20,$59,$4f,$55,$52,$20,$43
    .byte $4f,$4d,$50,$55,$54,$45,$52,$20,$4d,$41,$59,$22,$00
; 1570 print"{$a0}need repairs. If possible, try testing"
    .byte $17,$13,$22,$06,$99,$22,$a0,$4e,$45,$45,$44,$20,$52,$45,$50,$41
    .byte $49,$52,$53,$2e,$20,$c9,$46,$20,$50,$4f,$53,$53,$49,$42,$4c,$45
    .byte $2c,$20,$54,$52,$59,$20,$54,$45,$53,$54,$49,$4e,$47,$22,$00
; 1580 print" your REU on another computer before"
    .byte $43,$13,$2c,$06,$99,$22,$20,$59,$4f,$55,$52,$20,$d2,$c5,$d5,$20
    .byte $4f,$4e,$20,$41,$4e,$4f,$54,$48,$45,$52,$20,$43,$4f,$4d,$50,$55
    .byte $54,$45,$52,$20,$42,$45,$46,$4f,$52,$45,$22,$00
; 1590 print" contacting CMD."
    .byte $5b,$13,$36,$06,$99,$22,$20,$43,$4f,$4e,$54,$41,$43,$54,$49,$4e
    .byte $47,$20,$c3,$cd,$c4,$2e,$22,$00
; 1600 print"{wht} Press <RETURN> to end program"
    .byte $82,$13,$40,$06,$99,$22,$05,$20,$d0,$52,$45,$53,$53,$20,$3c,$d2
    .byte $c5,$d4,$d5,$d2,$ce,$3e,$20,$54,$4f,$20,$45,$4e,$44,$20,$50,$52
    .byte $4f,$47,$52,$41,$4d,$22,$00
; 1610 geta$:ifa$<>chr$(13)then1610
    .byte $9a,$13,$4a,$06,$a1,$41,$24,$3a,$8b,$41,$24,$b3,$b1,$c7,$28,$31
    .byte $33,$29,$a7,$31,$36,$31,$30,$00
; 1620 print"{clr}{home}{home}"
    .byte $a5,$13,$54,$06,$99,$22,$93,$13,$13,$22,$00
; 1630 new
    .byte $ab,$13,$5e,$06,$a2,$00
; 1700 forb=0to7:i=2^b
    .byte $bc,$13,$a4,$06,$81,$42,$b2,$30,$a4,$37,$3a,$49,$b2,$32,$ae,$42
    .byte $00
; 1702 ifwtheni=255-i
    .byte $cb,$13,$a6,$06,$8b,$57,$a7,$49,$b2,$32,$35,$35,$ab,$49,$00
; 1705 pokesb,i
    .byte $d5,$13,$a9,$06,$97,$53,$42,$2c,$49,$00
; 1710 ln$=mid$(h$,(iand15)+1,1):hn$=mid$(h$,int(i/16)+1,1)
    .byte $04,$14,$ae,$06,$4c,$4e,$24,$b2,$ca,$28,$48,$24,$2c,$28,$49,$af
    .byte $31,$35,$29,$aa,$31,$2c,$31,$29,$3a,$48,$4e,$24,$b2,$ca,$28,$48
    .byte $24,$2c,$b5,$28,$49,$ad,$31,$36,$29,$aa,$31,$2c,$31,$29,$00
; 1720 print"{left}{left}{left}{left}{left}{left}{left}{left}{left}{left}{left}{left}{left}"hn$ln$" $000000 ";
    .byte $2b,$14,$b8,$06,$99,$22,$9d,$9d,$9d,$9d,$9d,$9d,$9d,$9d,$9d,$9d
    .byte $9d,$9d,$9d,$22,$48,$4e,$24,$4c,$4e,$24,$22,$20,$24,$30,$30,$30
    .byte $30,$30,$30,$20,$22,$3b,$00
; 1730 sys14202:print"{rght}{rght}";:ifpeek(sb)=255thenb=7:goto1740
    .byte $52,$14,$c2,$06,$9e,$31,$34,$32,$30,$32,$3a,$99,$22,$1d,$1d,$22
    .byte $3b,$3a,$8b,$c2,$28,$53,$42,$29,$b2,$32,$35,$35,$a7,$42,$b2,$37
    .byte $3a,$89,$31,$37,$34,$30,$00
; 1735 ifpeek(sb)<>0then1500
    .byte $65,$14,$c7,$06,$8b,$c2,$28,$53,$42,$29,$b3,$b1,$30,$a7,$31,$35
    .byte $30,$30,$00
; 1740 nextb
    .byte $6c,$14,$cc,$06,$82,$42,$00
; 1750 gosub1900:return
    .byte $78,$14,$d6,$06,$8d,$31,$39,$30,$30,$3a,$8e,$00
; 1800 print"{cyn} Address alias                 : ";:sys14205:gosub1880
    .byte $b0,$14,$08,$07,$99,$22,$9f,$20,$c1,$44,$44,$52,$45,$53,$53,$20
    .byte $41,$4c,$49,$41,$53,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$3a,$9e,$31,$34,$32,$30
    .byte $35,$3a,$8d,$31,$38,$38,$30,$00
; 1810 print"{cyn} March C-                      : ";:sys14208:gosub1880
    .byte $e8,$14,$12,$07,$99,$22,$9f,$20,$cd,$41,$52,$43,$48,$20,$c3,$2d
    .byte $20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$3a,$9e,$31,$34,$32,$30
    .byte $38,$3a,$8d,$31,$38,$38,$30,$00
; 1820 print"{cyn} DMA boundary                  : ";:sys14211:gosub1880
    .byte $20,$15,$1c,$07,$99,$22,$9f,$20,$c4,$cd,$c1,$20,$42,$4f,$55,$4e
    .byte $44,$41,$52,$59,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20,$20
    .byte $20,$20,$20,$20,$20,$20,$3a,$20,$22,$3b,$3a,$9e,$31,$34,$32,$31
    .byte $31,$3a,$8d,$31,$38,$38,$30,$00
; 1830 return
    .byte $26,$15,$26,$07,$8e,$00
; 1850 ti$="000000"
    .byte $37,$15,$3a,$07,$54,$49,$24,$b2,$22,$30,$30,$30,$30,$30,$30,$22
    .byte $00
; 1852 sys14368:ifpeek(sb)=255thenreturn
    .byte $4f,$15,$3c,$07,$9e,$31,$34,$33,$36,$38,$3a,$8b,$c2,$28,$53,$42
    .byte $29,$b2,$32,$35,$35,$a7,$8e,$00
; 1854 ifti<600then1852
    .byte $60,$15,$3e,$07,$8b,$54,$49,$b3,$36,$30,$30,$a7,$31,$38,$35,$32
    .byte $00
; 1856 return
    .byte $66,$15,$40,$07,$8e,$00
; 1880 ifpeek(sb)=1thensys14441:print"{wht}Error!":goto1600
    .byte $8b,$15,$58,$07,$8b,$c2,$28,$53,$42,$29,$b2,$31,$a7,$9e,$31,$34
    .byte $34,$34,$31,$3a,$99,$22,$05,$c5,$52,$52,$4f,$52,$21,$22,$3a,$89
    .byte $31,$36,$30,$30,$00
; 1882 gosub1900:return
    .byte $97,$15,$5a,$07,$8d,$31,$39,$30,$30,$3a,$8e,$00
; 1900 ifpeek(sb)=255thenprint"{wht}BYPASS":bp=bp+1:return
    .byte $bb,$15,$6c,$07,$8b,$c2,$28,$53,$42,$29,$b2,$32,$35,$35,$a7,$99
    .byte $22,$05,$c2,$d9,$d0,$c1,$d3,$d3,$22,$3a,$42,$50,$b2,$42,$50,$aa
    .byte $31,$3a,$8e,$00
; 1902 print"{wht}OK":return
    .byte $c8,$15,$6e,$07,$99,$22,$05,$cf,$cb,$22,$3a,$8e,$00
; BASIC end link, then embedded machine-code destination word.
    .word 0,$3000
.logical $3000

; API entry vectors
    jmp $3021
    jmp $30cd
    jmp $375f   ; cpu
    jmp $3762   ; blocks
    jmp $3765   ; bytes
    jmp $3768   ; fill
    jmp $376b   ; irqtest
    jmp $376e   ; control
    jmp $3771   ; fftest
    jmp $3774   ; refresh
    jmp $3777   ; retain

; Identify host and probe readable REC registers
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda $fffb
    and #$01
    lsr a
    ror a
    sta $30cc   ; native-host flag
    bpl $303c
    lda $0a04
    and #$fe
    sta $0a04

; Cycle $00 to $FF through both address and length pairs
    ldx #$00
    txa
    sta $df02   ; host address low
    sta $df03   ; host address high
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df07   ; length low
    sta $df08   ; length high
    cmp $df02   ; host address low
    bne $30b9
    cmp $df03   ; host address high
    bne $30b9
    cmp $df04   ; REU offset low
    bne $30b9
    cmp $df05   ; REU offset high
    bne $30b9
    cmp $df07   ; length low
    bne $30b9
    cmp $df08   ; length high
    bne $30b9
    inx
    bne $303e

; Initialize sprite pointers and solid sprite bitmap
    ldx #$f8
    lda #$ff
    sta $0700,x
    inx
    bne $3076
    ldx #$c0
    sta $3f00,x   ; reloc
    inx
    bne $307e

; Position and color eight sprites
    ldx #$00
    ldy #$00
    txa
    sta $d027,x   ; sprite colors
    lda #$e0
    sta $d001,y
    lda $30c4,x
    sta $d000,y
    iny
    iny
    inx
    cpx #$08
    bcc $3088
    lda #$c0
    sta $d010
    lda #$00
    sta $d017
    sta $d01d
    sta $d01b
    sta $d026
    lda #$ff
    sta $d025

; Select pass or absent return code
    ldx #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    ldx #$ff
    stx $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Sprite X positions and native-host flag
    .byte $26,$4c,$72,$98,$be,$e4,$0a,$30   ; sprite X coordinates
    .byte $00   ; host flag

; Probe capacity in even-numbered 64 KiB banks
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $fb   ; bank count
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $df02   ; host address low
    sta $df08   ; length high
    lda #$01
    sta $df07   ; length low
    lda #$50
    sta $df03   ; host address high
    lda #$00
    jsr $3133

; Advance candidate bank by two
    inc $fb   ; bank count
    inc $fb   ; bank count
    lda $fb   ; bank count
    sta $df06   ; REU bank
    jsr $3133
    bne $3111
    jsr $311c
    cmp $fb   ; bank count
    bne $30fc

; Publish eight-bit bank count
    lda $fb   ; bank count
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Fetch offset zero from bank zero
    lda #$00
    sta $df06   ; REU bank
    jsr $312a
    ldx $fb   ; bank count
    stx $df06   ; REU bank
    rts

; Immediate one-byte REU-to-host transfer
    lda #$b1
    sta $df01   ; REC command
    lda $5000   ; host DMA buffer
    rts

; Write candidate tag from the accumulator
    sta $5000   ; host DMA buffer
    lda #$b0
    sta $df01   ; REC command
    jmp $3e51   ; probe_read
    nop
    nop
    nop
    nop

; Test the computer staging buffer
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    ldx #$00

; Prove the two zero-page pointer bytes
    stx $fe   ; host pointer / scratch
    stx $ff   ; host pointer high / scratch
    cpx $fe   ; host pointer / scratch
    bne $315c
    cpx $ff   ; host pointer high / scratch
    bne $315c
    inx
    bne $314b
    beq $3162
    lda #$01
    sta $fa   ; status / pattern
    plp
    rts

; Fill even and odd bytes with address information
    ldy #$00
    sty $fe   ; host pointer / scratch
    ldx #$50
    stx $ff   ; host pointer high / scratch
    lda $fe   ; host pointer / scratch
    sta ($fe),y   ; host pointer / scratch
    inc $fe   ; host pointer / scratch
    lda $ff   ; host pointer high / scratch
    sta ($fe),y   ; host pointer / scratch
    inc $fe   ; host pointer / scratch
    bne $316a
    inc $ff   ; host pointer high / scratch
    jsr $382f   ; pagehook
    nop
    bcc $316a

; Read and compare the address pairs
    ldx #$50
    stx $ff   ; host pointer high / scratch
    lda ($fe),y   ; host pointer / scratch
    cmp $fe   ; host pointer / scratch
    bne $31a0
    inc $fe   ; host pointer / scratch
    lda ($fe),y   ; host pointer / scratch
    cmp $ff   ; host pointer high / scratch
    bne $31a0
    inc $fe   ; host pointer / scratch
    bne $3184
    inc $ff   ; host pointer high / scratch
    jsr $382f   ; pagehook
    nop
    bcc $3184
    bcs $31a6
    lda #$02
    sta $fa   ; status / pattern
    plp
    rts

; Fill staging pages with an offset ramp
    ldx #$50
    stx $ff   ; host pointer high / scratch
    tya
    sta ($fe),y   ; host pointer / scratch
    iny
    bne $31aa
    inc $ff   ; host pointer high / scratch
    jsr $382f   ; pagehook
    nop
    bcc $31aa

; Verify the offset ramp
    ldx #$50
    stx $ff   ; host pointer high / scratch
    lda ($fe),y   ; host pointer / scratch
    cmp $fe   ; host pointer / scratch
    bne $31f0
    inc $fe   ; host pointer / scratch
    bne $31bc
    inc $ff   ; host pointer high / scratch
    jsr $382f   ; pagehook
    nop
    bcc $31bc

; Write and read both checkerboard polarities
    ldx #$50
    stx $ff   ; host pointer high / scratch
    lda #$55
    sta ($fe),y   ; host pointer / scratch
    cmp ($fe),y   ; host pointer / scratch
    bne $31f3
    lda #$aa
    sta ($fe),y   ; host pointer / scratch
    cmp ($fe),y   ; host pointer / scratch
    bne $31f3
    iny
    bne $31d2
    inc $ff   ; host pointer high / scratch
    jsr $382f   ; pagehook
    nop
    bcc $31d2

; Return host-buffer result
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$03
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$04
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Test two-byte tags at all REU page starts
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df08   ; length high
    sta $5000   ; host DMA buffer
    sta $5001   ; second host byte
    lda #$02
    sta $df07   ; length low
    lda #$00
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    lda #$50
    sta $df03   ; host address high

; Write tags over every page and bank
    lda #$b0
    sta $df01   ; REC command
    inc $df05   ; REU offset high
    inc $5000   ; host DMA buffer
    bne $322e
    inc $5001   ; second host byte
    lda $5001   ; second host byte
    jsr $383d   ; bankhook
    cmp $fb   ; bank count
    bne $322e

; Restart at REU address zero
    lda #$00
    sta $5000   ; host DMA buffer
    sta $5001   ; second host byte
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank

; Compare two-byte page and bank tags
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $327d
    inc $df05   ; REU offset high
    inc $5000   ; host DMA buffer
    bne $3259
    inc $5001   ; second host byte
    lda $5001   ; second host byte
    jsr $383d   ; bankhook
    cmp $fb   ; bank count
    bne $3259
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Test deferred DMA on a write to $FF00
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fe   ; host pointer / scratch
    sta $ff   ; host pointer high / scratch
    sta $df03   ; host address high
    sta $df08   ; length high
    lda #$01
    sta $df07   ; length low
    ldy #$80
    sty $df02   ; host address low

; Select RAM behind ROM or I/O for the temporary tag
    bit $30cc   ; native-host flag
    bmi $32c2
    lda $01
    and #$fc
    sta $01
    jmp $32c7
    lda #$3f
    sta $ff00   ; host MMU / trigger address

; Save host byte, tag page, initiate DMA and restore byte
    lda ($fe),y   ; host pointer / scratch
    pha
    lda $ff   ; host pointer high / scratch
    sta ($fe),y   ; host pointer / scratch
    jsr $3321
    pla
    sta ($fe),y   ; host pointer / scratch
    bit $30cc   ; native-host flag
    bmi $32e2
    lda $01
    ora #$03
    sta $01
    jmp $32e7
    lda #$0e
    sta $ff00   ; host MMU / trigger address

; Advance to the next host page
    jsr $3858   ; ffhook
    inc $df03   ; host address high
    inc $ff   ; host pointer high / scratch
    bne $32b4

; Fetch 256 captured tags and check their order
    lda #$00
    sta $df02   ; host address low
    sta $df07   ; length low
    lda #$50
    sta $df03   ; host address high
    lda #$01
    sta $df08   ; length high
    lda #$b1
    sta $df01   ; REC command
    ldx #$00
    txa
    cmp $5000,x   ; host DMA buffer
    bne $3316
    inx
    bne $330a
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Arm the controller and issue the $FF00 trigger
    bit $30cc   ; native-host flag
    bmi $332f
    lda $01
    ora #$03
    sta $01
    jmp $3334
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$a0
    sta $df01   ; REC command
    bit $30cc   ; native-host flag
    bmi $3347
    lda $01
    and #$fc
    sta $01
    jmp $3349
    lda #$3f
    sta $ff00   ; host MMU / trigger address
    rts

; Build host ramp and initialize byte addressing test
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$01
    sta $df08   ; length high
    ldy #$00
    sty $df07   ; length low
    tya
    sta $5000,y   ; host DMA buffer
    iny
    bne $335e
    lda #$00
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fc   ; test cursor / scratch
    lda #$50
    sta $df03   ; host address high

; Write the same 256-byte ramp to every page
    lda #$b0
    sta $df01   ; REC command
    inc $df05   ; REU offset high
    bne $3380
    inc $fc   ; test cursor / scratch
    lda $fc   ; test cursor / scratch
    jsr $383d   ; bankhook
    cmp $fb   ; bank count
    bne $3380

; Reset the verifier to the first bank
    ldx #$00
    dec $fc   ; test cursor / scratch
    txa
    sta $df05   ; REU offset high
    sta $df06   ; REU bank

; Compare one entire page with the ramp
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $33c4
    inc $df05   ; REU offset high
    bne $33a0

; Advance the verify bank cursor
    cpx $fc   ; test cursor / scratch
    inx
    jsr $3844   ; xhook
    bcc $33a0
    stx $fc   ; test cursor / scratch
    nop
    jsr $33d2
    bne $33c7
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$02
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Compare 256 independently addressed single bytes in bank zero
    lda #$00
    sta $df06   ; REU bank
    sta $df08   ; length high
    lda #$01
    sta $df07   ; length low
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $33f3
    inc $df02   ; host address low
    inc $df04   ; REU offset low
    bne $33df
    rts

; Enter one bit-fill or walking pattern pass
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$ff
    sta $d015   ; sprite enable
    lda #$00
    sta $df09   ; IRQ mask
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fe   ; host pointer / scratch
    sta $fc   ; test cursor / scratch
    lda #$50
    sta $df03   ; host address high
    sta $ff   ; host pointer high / scratch
    lda #$40
    sta $df08   ; length high
    lda #$00
    sta $df07   ; length low

; Start a 16 KiB block from a fixed host byte
    lda #$80
    jsr $384b   ; fillhook
    lda $fa   ; status / pattern
    sta $5000   ; host DMA buffer
    lda #$b0
    sta $df01   ; REC command

; Exchange, store and fetch the 16 KiB staging area
    lda #$00
    sta $df0a   ; address control
    lda #$b2
    sta $df01   ; REC command
    lda #$b0
    sta $df01   ; REC command
    lda #$b1
    sta $df01   ; REC command

; Verify first byte and both fixed-address modes
    lda $5000   ; host DMA buffer
    cmp $fa   ; status / pattern
    bne $3498
    lda #$40
    sta $df0a   ; address control
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $3495
    lda #$80
    sta $df0a   ; address control
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $3495

; Advance the block address and bank
    lda #$40
    clc
    adc $df05   ; REU offset high
    sta $df05   ; REU offset high
    bne $3426

; Cycle all eight sprite colors
    ldx #$00
    inc $d027,x   ; sprite colors
    inx
    cpx #$08
    bcc $347f
    inc $fc   ; test cursor / scratch
    lda $fc   ; test cursor / scratch
    sta $df06   ; REU bank
    cmp $fb   ; bank count
    bne $3426

; Publish result and disable the sprites
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$02
    sta $fa   ; status / pattern
    lda #$00
    sta $d015   ; sprite enable
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Save IRQ vector and install private interrupt handler
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$7f
    sta $dc0d   ; CIA1 interrupt control
    sta $dd0d   ; CIA2 interrupt control
    bit $dc0d   ; CIA1 interrupt control
    bit $dd0d   ; CIA2 interrupt control
    lda $0314   ; IRQ vector low
    pha
    lda $0315   ; IRQ vector high
    pha
    lda #$4e
    sta $0314   ; IRQ vector low
    lda #$35
    sta $0315   ; IRQ vector high

; Configure a one-byte transfer for interrupt tests
    lda #$00
    sta $df0a   ; address control
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fc   ; test cursor / scratch
    sta $df08   ; length high
    lda #$50
    sta $df03   ; host address high
    lda #$01
    sta $df07   ; length low

; Enable end-of-block interrupts and issue STORE
    lda #$c0
    sta $df09   ; IRQ mask
    sta $5000   ; host DMA buffer
    lda #$c0
    ldx #$b0
    jsr $3538
    bne $3518

; Force a VERIFY mismatch and require its interrupt
    lda #$a0
    sta $df09   ; IRQ mask
    lda #$00
    sta $fc   ; test cursor / scratch
    sta $5000   ; host DMA buffer
    lda #$a0
    ldx #$b3
    jsr $3538
    bne $351b
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$02

; Restore IRQ vector and re-enable CIA1 timer-A interrupts
    sta $fa   ; status / pattern
    lda #$00
    sta $df09   ; IRQ mask
    pla
    sta $0315   ; IRQ vector high
    pla
    sta $0314   ; IRQ vector low
    lda #$81
    sta $dc0d   ; CIA1 interrupt control
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Wait for the requested status flags with a finite timeout
    sta $fe   ; host pointer / scratch
    stx $df01   ; REC command
    cli
    ldx #$00
    lda $fc   ; test cursor / scratch
    and $fe   ; host pointer / scratch
    cmp $fe   ; host pointer / scratch
    beq $354c
    dex
    bne $3540
    inx
    sei
    rts

; Record REU status and return directly from IRQ
    lda $df00   ; REC status
    sta $fc   ; test cursor / scratch
    bit $30cc   ; native-host flag
    bpl $355c
    pla
    sta $ff00   ; host MMU / trigger address
    pla
    tay
    pla
    tax
    pla
    rti

; Exercise incrementing and fixed DMA address modes
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df09   ; IRQ mask
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fc   ; test cursor / scratch
    sta $df07   ; length low
    lda #$50
    sta $df03   ; host address high
    lda #$01
    sta $df08   ; length high

; Seed a 256-byte host buffer with $AA
    lda #$aa
    ldx #$00
    sta $5000,x   ; host DMA buffer
    inx
    bne $358d

; Store and verify a normally incremented transfer
    lda #$00
    sta $df0a   ; address control
    lda #$b0
    sta $df01   ; REC command
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $35fb

; Hold host address fixed and fill REU page with zero
    lda #$00
    sta $5000   ; host DMA buffer
    lda #$80
    sta $df0a   ; address control
    lda #$b0
    sta $df01   ; REC command
    lda #$00
    sta $df0a   ; address control
    lda #$b1
    jsr $3851   ; cmdhook
    ldx #$00
    lda $5000,x   ; host DMA buffer
    bne $35fe
    inx
    bne $35c4

; Store a mixed host page and fetch from a fixed REU address
    lda #$aa
    sta $5000   ; host DMA buffer
    lda #$b0
    sta $df01   ; REC command
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $3601
    lda #$40
    sta $df0a   ; address control
    lda #$b1
    sta $df01   ; REC command
    lda #$aa
    ldx #$00
    cmp $5000,x   ; host DMA buffer
    bne $3604
    inx
    bne $35f0
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$02
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$03
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$04
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Fill all banks with the refresh pattern
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df09   ; IRQ mask
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $df05   ; REU offset high
    sta $df06   ; REU bank
    sta $fc   ; test cursor / scratch
    sta $df07   ; length low
    sta $df08   ; length high
    lda #$50
    sta $df03   ; host address high
    lda #$80
    sta $df0a   ; address control
    lda $fa   ; status / pattern
    sta $5000   ; host DMA buffer

; Store and immediately verify one entire 64 KiB bank
    lda #$b0
    jsr $3851   ; cmdhook
    lda #$b3
    sta $df01   ; REC command
    lda #$20
    bit $df00   ; REC status
    bne $365d
    inc $fc   ; test cursor / scratch
    lda $fc   ; test cursor / scratch
    sta $df06   ; REU bank
    cmp $fb   ; bank count
    bne $363e
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Verify retained data after the BASIC wait
    php
    sei
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df06   ; REU bank
    sta $fc   ; test cursor / scratch

; Compare the unchanged pattern across one bank
    lda #$b3
    jsr $3851   ; cmdhook
    lda #$20
    bit $df00   ; REC status
    bne $3690
    inc $fc   ; test cursor / scratch
    lda $fc   ; test cursor / scratch
    sta $df06   ; REU bank
    cmp $fb   ; bank count
    bne $3676
    lda #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
    lda #$01
    sta $fa   ; status / pattern
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts

; Run one walking pattern through the original fill engine
sym_walk_entry:
    php
    cld
    lda #$80
    sta $375e   ; active
    jsr $33f4
    lda #$00
    sta $375e   ; active
    lda $fa   ; status / pattern
    bne $36c1
    lda $fb   ; bank count
    sec
    sbc #$01
    sta $375a   ; address
    lda #$ff
    sta $375b
    sta $375c
    jsr $36dc   ; draw_address
sym_walk_return:
    plp
    rts

; Apply address control and update only active walking rows
sym_block_hook:
    sta $df0a   ; address control
    bit $375e
    bmi $36cc
    rts
sym_walking_block:
    lda $fc   ; test cursor / scratch
    sta $375a   ; address
    lda $df05   ; REU offset high
    sta $375b
    lda #$00
    sta $375c

; Redraw six hex digits and restore the editor cursor
sym_draw_address:
    php
    sei
    cld
    txa
    pha
    tya
    pha
    ldx #$05
sym_save_zp:
    lda $fa,x   ; status / pattern
    pha
    dex
    bpl $36e5
    bit $30cc   ; native-host flag
    bpl $36f9
    lda $ff00   ; host MMU / trigger address
    pha
    lda #$00
    sta $ff00   ; host MMU / trigger address
sym_editor_ready:
    lda #$07
    sta $375d   ; moves
sym_move_left:
    lda #$9d
    jsr $ffd2   ; KERNAL CHROUT
    dec $375d   ; moves
    bne $36fe
    lda $375a   ; address
    jsr $3738   ; print_byte
    lda $375b
    jsr $3738   ; print_byte
    lda $375c
    jsr $3738   ; print_byte
    lda #$1d
    jsr $ffd2   ; KERNAL CHROUT
    bit $30cc   ; native-host flag
    bpl $3728
    pla
    sta $ff00   ; host MMU / trigger address
sym_editor_done:
    ldx #$00
sym_restore_zp:
    pla
    sta $fa,x   ; status / pattern
    inx
    cpx #$06
    bne $372a
    pla
    tay
    pla
    tax
    plp
    rts

; Print both nibbles of a byte
sym_print_byte:
    pha
    lsr a
    lsr a
    lsr a
    lsr a
    jsr $3743   ; print_digit
    pla
    and #$0f

; Translate one nibble to PETSCII
sym_print_digit:
    tax
    lda $374a,x   ; digits
    jmp $ffd2   ; KERNAL CHROUT
sym_digits:
    .byte $30,$31,$32,$33,$34,$35,$36,$37   ; hex PETSCII
    .byte $38,$39,$c1,$c2,$c3,$c4,$c5,$c6   ; hex PETSCII
sym_address:
    .byte $00,$00,$00   ; bank, page, offset
sym_moves:
    .byte $00   ; cursor count
sym_active:
    .byte $00   ; walking active

; Select a wrapped test through its even table offset
sym_cpu:
    ldx #$00
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_blocks:
    ldx #$02
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_bytes:
    ldx #$04
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_fill:
    ldx #$06
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_irqtest:
    ldx #$08
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_control:
    ldx #$0a
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_fftest:
    ldx #$0c
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_refresh:
    ldx #$0e
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_retain:
    ldx #$10
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_walking:
    ldx #$12
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_alias:
    ldx #$14
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_march:
    ldx #$16
    .byte $2c   ; BIT abs skips next 2 bytes on fall-through
sym_cross:
    ldx #$18

; Save caller status and stack depth at a safe return point
sym_run:
    php
    sei
    cld
    lda $37ac,x   ; routines
    sta $379c
    lda $37ad,x
    sta $379d
    tsx
    stx $37c6   ; savedsp
    jsr $37fd   ; poll

; Self-modified JSR to the selected core
sym_dispatch:
    jsr $ffff
    lda $fa   ; status / pattern
    bne $37a5
    jsr $37fd   ; poll

; Restore host mapping and return through the original SYS stack
sym_finish:
    lda #$00
    sta $ff00   ; host MMU / trigger address
    plp
    rts
sym_routines:
    .word $3142   ; core target 0
    .word $31fe   ; core target 1
    .word $334d   ; core target 2
    .word $33f4   ; core target 3
    .word $34a8   ; core target 4
    .word $3562   ; core target 5
    .word $3288   ; core target 6
    .word $360f   ; core target 7
    .word $3668   ; core target 8
    .word $369b   ; core target 9
    .word $3aaf   ; core target 10
    .word $3b60   ; core target 11
    .word $3c61   ; core target 12
sym_savedsp:
    .byte $00   ; savedsp
sym_held:
    .byte $00   ; held

; Probe CIA1 for a fresh physical SPACE press
sym_key:
    lda $dc00   ; CIA1 port A
    pha
    lda #$ff
    sta $dc00   ; CIA1 port A
    lda $dc01   ; CIA1 port B
    and #$10
    beq $37f2
    lda #$7f
    sta $dc00   ; CIA1 port A
    lda $dc01   ; CIA1 port B
    and #$10
    bne $37f2
    pla
    sta $dc00   ; CIA1 port A
    lda $37c7   ; held
    bne $37fb
    inc $37c7   ; held
    sec
    rts

; Release re-arms the one-shot latch
sym_keyup:
    pla
    sta $dc00   ; CIA1 port A
    lda #$00
    sta $37c7   ; held
sym_idle:
    clc
    rts

; Preserve flags and A on the no-key path
sym_poll:
    php
    pha
    jsr $37c8   ; key
    bcs $3807
    pla
    plp
    rts

; Unwind to the wrapper and publish bypass
sym_skip:
    ldx $37c6   ; savedsp
    txs
    lda #$00
    sta $375e   ; active
    sta $d015   ; sprite enable
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    lda #$ff
    sta $fa   ; status / pattern
    jmp $37a5   ; finish

; Return the SPACE result to the BASIC retention wait
sym_waitkey:
    php
    sei
    jsr $37c8   ; key
    lda #$00
    sbc #$00
    eor #$ff
    sta $fa   ; status / pattern
    plp
    rts

; Poll every fourth host-buffer page
sym_pagehook:
    lda $ff   ; host pointer high / scratch
    and #$03
    bne $3838
    jsr $37fd   ; poll
sym_pagefast:
    lda $ff   ; host pointer high / scratch
    cmp #$90
    rts

; Poll and store a new DMA bank
sym_bankhook:
    jsr $37fd   ; poll
    sta $df06   ; REU bank
    rts

; Preserve compare carry while selecting verify bank
sym_xhook:
    jsr $37fd   ; poll
    stx $df06   ; REU bank
    rts

; Poll at the existing 16 KiB pattern boundary
sym_fillhook:
    jsr $37fd   ; poll
    jmp $36c3   ; block_hook

; Poll before issuing the original DMA command
sym_cmdhook:
    jsr $37fd   ; poll
    sta $df01   ; REC command
    rts

; Poll every 16 host pages during the trigger test
sym_ffhook:
    lda $ff   ; host pointer high / scratch
    and #$0f
    bne $3861
    jsr $37fd   ; poll
sym_ffquick:
    inc $df04   ; REU offset low
    rts

; Show the prompt beneath REU Capacity
sym_banneron:
    lda #$01
    bne $3870

; Erase a visible prompt on completion or error
sym_banneroff:
    lda $38c8   ; shown
    beq $38a9
    lda #$00

; Preserve editor cursor while changing the prompt
sym_banner:
    sta $38c8   ; shown
    sec
    jsr $fff0   ; KERNAL PLOT
    stx $38c9   ; savedrow
    sty $38ca   ; savedcol
    clc
    ldx #$04
    ldy #$01
    jsr $fff0   ; KERNAL PLOT
    ldx #$00
sym_bannerloop:
    stx $38cb   ; tmpx
    lda $38aa,x   ; bannertext
    beq $389f
    ldy $38c8   ; shown
    bne $3896
    lda #$20
sym_putbanner:
    jsr $ffd2   ; KERNAL CHROUT
    ldx $38cb   ; tmpx
    inx
    bne $3887
sym_bannerend:
    clc
    ldx $38c9   ; savedrow
    ldy $38ca   ; savedcol
    jmp $fff0   ; KERNAL PLOT
sym_bannerret:
    rts
sym_bannertext:
    .byte $d0,$52,$45,$53,$53,$20   ; prompt / terminator
    .byte $3c,$d3,$d0,$c1,$c3,$c5   ; prompt / terminator
    .byte $3e,$20,$54,$4f,$20,$42   ; prompt / terminator
    .byte $59,$50,$41,$53,$53,$20   ; prompt / terminator
    .byte $54,$45,$53,$54,$00,$00   ; prompt / terminator
sym_shown:
    .byte $00   ; shown
sym_savedrow:
    .byte $00   ; savedrow
sym_savedcol:
    .byte $00   ; savedcol
sym_tmpx:
    .byte $00   ; tmpx
sym_bank:
    .byte $00   ; bank
sym_page:
    .byte $00   ; page
sym_offset:
    .byte $00   ; offset
sym_phase:
    .byte $00   ; phase
sym_expect:
    .byte $00   ; expect
sym_actual:
    .byte $00   ; actual
sym_field:
    .byte $00   ; field
sym_tick:
    .byte $00   ; tick
sym_mode:
    .byte $00   ; mode
sym_stage:
    .byte $00   ; stage
sym_acmd:
    .byte $00   ; acmd

; Initialize common DMA state and a one-page transfer
sym_cstart:
    lda #$0e
    sta $ff00   ; host MMU / trigger address
    lda #$00
    sta $df09   ; IRQ mask
    sta $df0a   ; address control
    sta $df02   ; host address low
    sta $df04   ; REU offset low
    sta $38cc   ; bank
    sta $38cd   ; page
    sta $38ce   ; offset
    sta $38cf   ; phase
    sta $38d3   ; tick
    sta $fa   ; status / pattern
    sta $df07   ; length low
    lda #$01
    sta $df08   ; length high
    lda #$50
    sta $df03   ; host address high
    rts

; Begin at $000000
sym_origin:
    lda #$00
    sta $38cc   ; bank
    sta $38cd   ; page
    sta $38ce   ; offset
    rts

; Compute the inclusive last byte from the bank sentinel
sym_endpoint:
    lda $fb   ; bank count
    sec
    sbc #$01
    sta $38cc   ; bank
    lda #$ff
    sta $38cd   ; page
    sta $38ce   ; offset
    rts

; Program the software page and bank
sym_dma_page:
    lda $38cd   ; page
    sta $df05   ; REU offset high
    lda $38cc   ; bank
    sta $df06   ; REU bank
    rts

; Increment page then bank, carry set at end
sym_advance:
    inc $38cd   ; page
    bne $3942
    inc $38cc   ; bank
    lda $38cc   ; bank
    cmp $fb   ; bank count
    beq $3944
sym_morerows:
    clc
    rts
sym_nomore:
    sec
    rts

; Decrement page then bank, carry set at the start
sym_retreat:
    lda $38cd   ; page
    bne $3953
    lda $38cc   ; bank
    beq $3944
    dec $38cc   ; bank
sym_downpage:
    dec $38cd   ; page
    clc
    rts

; Preserve workspace and draw one fixed-width field
sym_display:
    php
    sei
    cld
    ldx #$05
sym_savezp:
    lda $fa,x   ; status / pattern
    pha
    dex
    bpl $395d
    bit $30cc   ; native-host flag
    bpl $3971
    lda $ff00   ; host MMU / trigger address
    pha
    lda #$00
    sta $ff00   ; host MMU / trigger address
sym_editready:
    ldx #$12
    lda #$9d
    jsr $39f7   ; repeatout
    lda $38d2   ; field
    cmp #$ff
    beq $39a1
    asl a
    asl a
    asl a
    tax
    ldy #$08
sym_phasechars:
    lda $3a0a,x   ; phases
    stx $38cb   ; tmpx
    sty $3a09   ; tmpy
    jsr $ffd2   ; KERNAL CHROUT
    ldx $38cb   ; tmpx
    ldy $3a09   ; tmpy
    inx
    dey
    bne $3985
    jsr $39e0   ; drawaddr
    jmp $39c4   ; drawdone

; Print the byte address, expected value and observed value
sym_drawerror:
    jsr $39e0   ; drawaddr
    lda #$20
    jsr $ffd2   ; KERNAL CHROUT
    lda #$c5
    jsr $ffd2   ; KERNAL CHROUT
    lda $38d0   ; expect
    jsr $3738   ; print_byte
    lda #$20
    jsr $ffd2   ; KERNAL CHROUT
    lda #$d2
    jsr $ffd2   ; KERNAL CHROUT
    lda $38d1   ; actual
    jsr $3738   ; print_byte
sym_drawdone:
    ldx #$03
    lda #$1d
    jsr $39f7   ; repeatout
    bit $30cc   ; native-host flag
    bpl $39d4
    pla
    sta $ff00   ; host MMU / trigger address
sym_drawret:
    ldx #$00
sym_restzp:
    pla
    sta $fa,x   ; status / pattern
    inx
    cpx #$06
    bne $39d6
    plp
    rts

; Print the six-digit REU address
sym_drawaddr:
    lda #$24
    jsr $ffd2   ; KERNAL CHROUT
    lda $38cc   ; bank
    jsr $3738   ; print_byte
    lda $38cd   ; page
    jsr $3738   ; print_byte
    lda $38ce   ; offset
    jmp $3738   ; print_byte

; Repeat a cursor movement without scrolling
sym_repeatout:
    sta $39fe
sym_rept:
    stx $38cb   ; tmpx
sym_reptchar:
    lda #$00
    jsr $ffd2   ; KERNAL CHROUT
    ldx $38cb   ; tmpx
    dex
    bne $39fa
    rts
sym_tmpy:
    .byte $00   ; tmpy
sym_phases:
    .byte $d7,$d2,$20,$cc,$cf,$d7,$20,$20   ; phase 0
    .byte $d2,$c4,$20,$cc,$cf,$d7,$20,$20   ; phase 1
    .byte $d7,$d2,$20,$cd,$c9,$c4,$20,$20   ; phase 2
    .byte $d2,$c4,$20,$cd,$c9,$c4,$20,$20   ; phase 3
    .byte $d7,$d2,$20,$c8,$c9,$c7,$c8,$20   ; phase 4
    .byte $d2,$c4,$20,$c8,$c9,$c7,$c8,$20   ; phase 5
    .byte $31,$20,$c6,$c9,$cc,$cc,$20,$20   ; phase 6
    .byte $32,$20,$d5,$d0,$20,$20,$20,$20   ; phase 7
    .byte $33,$20,$d5,$d0,$20,$20,$20,$20   ; phase 8
    .byte $34,$20,$c4,$cf,$d7,$ce,$20,$20   ; phase 9
    .byte $35,$20,$c4,$cf,$d7,$ce,$20,$20   ; phase 10
    .byte $36,$20,$d2,$c5,$c1,$c4,$20,$20   ; phase 11
    .byte $c3,$d2,$cf,$d3,$d3,$20,$20,$20   ; phase 12
    .byte $cc,$c9,$ce,$c5,$c1,$d2,$20,$20   ; phase 13
    .byte $35,$31,$32,$cb,$d7,$d2,$c1,$d0   ; phase 14
    .byte $d2,$c5,$c3,$c8,$c5,$c3,$cb,$20   ; phase 15

; Retain fault detail and publish status one
sym_fault:
    lda #$ff
    sta $38d2   ; field
    jsr $3958   ; display
    lda #$01
    sta $fa   ; status / pattern
    rts

; Poll every 4 KiB, redraw every 16 KiB
sym_feedback:
    lda $38d3   ; tick
    and #$0f
    bne $3aab
    jsr $37fd   ; poll
    lda $38d3   ; tick
    and #$3f
    bne $3aab
    jsr $3958   ; display
sym_quiet:
    inc $38d3   ; tick
    rts

; Test all implemented address bits in three whole-memory patterns
sym_alias_core:
    jsr $38d7   ; cstart
    ldx #$00
sym_make_low:
    txa
    sta $5000,x   ; host DMA buffer
    inx
    bne $3ab4

; Select write or verify for the current address component
sym_apass:
    jsr $3909   ; origin
    lda $38cf   ; phase
    sta $38d2   ; field
    and #$01
    ora #$b0
    cmp #$b1
    bne $3ace
    lda #$b3
sym_acset:
    sta $38d6   ; acmd
    lda #$00
    sta $38d3   ; tick

; Transfer one page using the selected pattern
sym_apage:
    jsr $3926   ; dma_page
    jsr $3a97   ; feedback
    ldx $38cf   ; phase
    lda #$00
    cpx #$02
    bcc $3af9
    lda $38cd   ; page
    cpx #$04
    bcc $3aef
    lda $38cc   ; bank
sym_aval:
    sta $5200   ; fixed pattern source
    lda #$52
    sta $df03   ; host address high
    lda #$80
sym_atransfer:
    sta $df0a   ; address control
    lda $38d6   ; acmd
    sta $df01   ; REC command
    lda $df00   ; REC status
    and #$20
    bne $3b1e
    jsr $3933   ; advance
    bcc $3ad6
    inc $38cf   ; phase
    lda $38cf   ; phase
    cmp #$06
    bne $3abb
    jsr $3915   ; endpoint
    jmp $3958   ; display

; Fetch the failing page for independent byte comparison
sym_aliasbad:
    lda #$00
    sta $df0a   ; address control
    lda #$51
    sta $df03   ; host address high
    lda #$b1
    sta $df01   ; REC command
    ldx #$00
sym_findbad:
    lda $5000,x   ; host DMA buffer
    ldy $38cf   ; phase
    cpy #$02
    bcc $3b3c
    lda $5200   ; fixed pattern source
sym_cmpbad:
    cmp $5100,x   ; fault readback page
    bne $3b51
    inx
    bne $3b2f
    lda #$0f
    sta $38d2   ; field
    jsr $3958   ; display
    lda #$01
    sta $fa   ; status / pattern
    rts

; Save expected, actual and offset for display
sym_badfound:
    sta $38d0   ; expect
    lda $5100,x   ; fault readback page
    sta $38d1   ; actual
    stx $38ce   ; offset
    jmp $3a8a   ; fault

; Execute six ordered March C- elements
sym_march_core:
    jsr $38d7   ; cstart

; Patch immediate compare and replacement values
sym_mpass:
    ldx $38cf   ; phase
    lda $3c55,x   ; mfrom
    sta $3bd2
    sta $3c29
    sta $38d0   ; expect
    lda $3c5b,x   ; mto
    sta $3bd6
    sta $3c1e
    ldy #$00
sym_mprep:
    sta $5000,y   ; host DMA buffer
    iny
    bne $3b7d
    txa
    clc
    adc #$06
    sta $38d2   ; field
    lda #$00
    sta $38d3   ; tick
    sta $df04   ; REU offset low
    sta $df07   ; length low
    lda #$01
    sta $df08   ; length high
    cpx #$03
    bcc $3bb1
    cpx #$05
    beq $3bb1
    jsr $3915   ; endpoint
    lda #$00
    sta $df08   ; length high
    lda #$01
    sta $df07   ; length low
    bne $3bb4
sym_mup:
    jsr $3909   ; origin

; Choose fill, up-swap, down-swap or final verify
sym_mpage:
    jsr $3926   ; dma_page
    jsr $3a97   ; feedback
    ldx $38cf   ; phase
    beq $3c0a
    cpx #$05
    beq $3bdf
    cpx #$03
    bcs $3c16
    lda #$b2
    sta $df01   ; REC command
    ldx #$00

; Check and re-arm each captured byte of an ascending page
sym_mcheck:
    lda $5000,x   ; host DMA buffer
sym_mcmp:
    cmp #$00
    bne $3c4c
sym_mval:
    lda #$00
    sta $5000,x   ; host DMA buffer
    inx
    bne $3bce
    beq $3c0f

; Verify the final all-zero state
sym_mread:
    lda #$b3
    sta $df01   ; REC command
    lda $df00   ; REC status
    and #$20
    beq $3c0f
    lda #$b1
    sta $df01   ; REC command
    ldx #$00
sym_msearch:
    lda $5000,x   ; host DMA buffer
    cmp $38d0   ; expect
    bne $3c4c
    inx
    bne $3bf2
    lda #$0f
    sta $38d2   ; field
    jsr $3958   ; display
    lda #$01
    sta $fa   ; status / pattern
    rts
sym_mfill:
    lda #$b0
    sta $df01   ; REC command
sym_mnext:
    jsr $3933   ; advance
    bcc $3bb4
    bcs $3c39

; Swap one byte at a time in descending address order
sym_mdown:
    ldx #$ff
    ldy #$b2
sym_dbyte:
    stx $df04   ; REU offset low
sym_dval:
    lda #$00
    sta $5000   ; host DMA buffer
    sty $df01   ; REC command
    lda $5000   ; host DMA buffer
sym_dcmp:
    cmp #$00
    bne $3c4c
    dex
    cpx #$ff
    bne $3c1a
    jsr $3946   ; retreat
    bcs $3c39
    jmp $3bb4   ; mpage
sym_mended:
    inc $38cf   ; phase
    lda $38cf   ; phase
    cmp #$06
    beq $3c46
    jmp $3b63   ; mpass
sym_mdone:
    jsr $3915   ; endpoint
    jmp $3958   ; display

; Capture the pre-write value that failed comparison
sym_mfail:
    sta $38d1   ; actual
    stx $38ce   ; offset
    jmp $3a8a   ; fault
sym_mfrom:
    .byte $00,$00,$ff,$00,$ff,$00   ; March read values
sym_mto:
    .byte $00,$ff,$00,$ff,$00,$00   ; March write values

; Exercise all internal 64 KiB DMA boundaries
sym_cross_core:
    jsr $38d7   ; cstart
    lda #$00
    sta $df08   ; length high
    sta $38d4   ; mode
    lda #$01
    sta $3e50   ; edge

; Prepare the boundaries and report this crossing
sym_cedge:
    jsr $37fd   ; poll
    lda $3e50   ; edge
    sec
    sbc #$01
    sta $38cc   ; bank
    lda #$ff
    sta $38cd   ; page
    lda #$f0
    sta $38ce   ; offset
    lda #$0c
    sta $38d2   ; field
    jsr $3958   ; display
    ldx #$10
    lda #$a5
sym_cseed:
    sta $5000,x   ; host DMA buffer
    dex
    bpl $3c93
    lda #$11
    sta $df07   ; length low
    jsr $3e00   ; head
    lda #$b0
    sta $df01   ; REC command
    lda $3e50   ; edge
    jsr $3e26   ; tail
    lda #$b0
    sta $df01   ; REC command
    lda $3e50   ; edge
    and #$07
    bne $3cc6
    lda $3e50   ; edge
    sec
    sbc #$08
    jsr $3e26   ; tail
    lda #$b0
    sta $df01   ; REC command

; Construct a 32-byte $40 to $5F payload
sym_cmakel:
    ldx #$1f
sym_cload:
    txa
    ora #$40
    sta $5000,x   ; host DMA buffer
    dex
    bpl $3cc8
    jsr $3e04   ; span
    lda #$b0
    sta $df01   ; REC command
    jsr $3e00   ; head
    jsr $3e3b   ; fetch17
    ldx #$00
    lda #$a5
    cmp $5000   ; host DMA buffer
    beq $3ceb
    jmp $3da0   ; cbad
sym_chead:
    txa
    ora #$40
    inx
    cmp $5000,x   ; host DMA buffer
    bne $3ce8
    cpx #$10
    bne $3ceb
    lda $3e50   ; edge
    jsr $3e26   ; tail
    jsr $3e3b   ; fetch17
    lda $3e50   ; edge
    and #$07
    bne $3d51
    lda $5000   ; host DMA buffer
    cmp #$50
    beq $3d17
    cmp #$a5
    bne $3d51
    lda #$02
    bne $3d19
sym_cnormal:
    lda #$01

; Classify the first 512 KiB edge or reconcile a later edge
sym_classify:
    ldx $38d4   ; mode
    beq $3d26
    cmp $38d4   ; mode
    beq $3d26
    lda $38d4   ; mode
sym_setmode:
    sta $38d4   ; mode
    cmp #$02
    beq $3d42
    jsr $3ddc   ; checktail
    lda $3e50   ; edge
    sec
    sbc #$08
    jsr $3e26   ; tail
    jsr $3e3b   ; fetch17
    jsr $3df3   ; guardall
    jmp $3d54   ; cfetch

; Check guard and wrapped tail separately
sym_cwrap:
    jsr $3df3   ; guardall
    lda $3e50   ; edge
    sec
    sbc #$08
    jsr $3e26   ; tail
    jsr $3e3b   ; fetch17
sym_clin:
    jsr $3ddc   ; checktail

; Poison host buffer and fetch across the same edge
sym_cfetch:
    ldx #$1f
    lda #$c7
sym_cpoison:
    sta $5000,x   ; host DMA buffer
    dex
    bpl $3d58
    jsr $3e04   ; span
    lda #$b1
    sta $df01   ; REC command
    ldx #$00
sym_cverify:
    txa
    ora #$40
    cmp $5000,x   ; host DMA buffer
    bne $3da0
    inx
    cpx #$20
    bne $3d68
    inc $3e50   ; edge
    lda $3e50   ; edge
    cmp $fb   ; bank count
    beq $3d82
    jmp $3c71   ; cedge
    lda #$0d
    ldx $38d4   ; mode
    cpx #$02
    bne $3d8d
    lda #$0e
sym_cdone:
    sta $38d2   ; field
    jsr $3915   ; endpoint
    lda #$00
    sta $38cd   ; page
    lda #$10
    sta $38ce   ; offset
    jmp $3958   ; display

; Convert the failing buffer offset to an REU address
sym_cbad:
    sta $38d0   ; expect
    lda $5000,x   ; host DMA buffer
    sta $38d1   ; actual
    txa
    clc
    adc $38ce   ; offset
    sta $38ce   ; offset
    bcc $3dd2
    inc $38cd   ; page
    bne $3dd2
    inc $38cc   ; bank
    lda $38d4   ; mode
    cmp #$02
    bne $3dd2
    lda $38cc   ; bank
    and #$07
    bne $3dd2
    lda $38cc   ; bank
    sec
    sbc #$08
    sta $38cc   ; bank
sym_cerr:
    ldx $37c6   ; savedsp
    txs
    jsr $3a8a   ; fault
    jmp $37a5   ; finish

; Check 16 data bytes and the following guard
sym_checktail:
    ldx #$00
sym_ctv:
    txa
    ora #$50
    cmp $5000,x   ; host DMA buffer
    bne $3da0
    inx
    cpx #$10
    bne $3dde
    lda #$a5
    cmp $5010
    bne $3da0
    rts

; Require all 17 bytes of the unused window to remain $A5
sym_guardall:
    ldx #$10
    lda #$a5
sym_cg:
    cmp $5000,x   ; host DMA buffer
    bne $3da0
    dex
    bpl $3df7
    rts

; Select guard at previous bank offset $FFEF
sym_head:
    lda #$ef
    bne $3e0b

; Select 32-byte span beginning at offset $FFF0
sym_span:
    lda #$20
    sta $df07   ; length low
    lda #$f0
sym_sethead:
    sta $38ce   ; offset
    sta $df04   ; REU offset low
    lda #$ff
    sta $38cd   ; page
    sta $df05   ; REU offset high
    lda $3e50   ; edge
    sec
    sbc #$01
    sta $38cc   ; bank
    sta $df06   ; REU bank
    rts

; Select offset zero of the chosen bank
sym_tail:
    sta $38cc   ; bank
    sta $df06   ; REU bank
    lda #$00
    sta $38cd   ; page
    sta $38ce   ; offset
    sta $df05   ; REU offset high
    sta $df04   ; REU offset low
    rts

; Poison host destination, then fetch a 17-byte region
sym_fetch17:
    ldx #$10
    lda #$c7
sym_fpoison:
    sta $5000,x   ; host DMA buffer
    dex
    bpl $3e3f
    lda #$11
    sta $df07   ; length low
    lda #$b1
    sta $df01   ; REC command
    rts
sym_edge:
    .byte $00   ; edge

; Distinguish real candidate storage from echoed or stale data
sym_probe_read:
    lda #$01
    sta $df04   ; REU offset low
    lda $fb   ; bank count
    eor #$ff
    sta $5000   ; host DMA buffer
    lda #$b0
    sta $df01   ; REC command
    lda #$00
    sta $df04   ; REU offset low
    jsr $312a
    cmp $fb   ; bank count
    rts
    .fill $93,$00   ; loader page alignment

; Locate the packed source using a return address from the stack
sym_reloc:
    php
    sei
    cld
    lda #$60
    sta $fe   ; host pointer / scratch
    jsr $00fe   ; host pointer / scratch
    tsx
    lda $0100,x
    sta $ff   ; host pointer high / scratch
    dex
    lda $0100,x
    sta $fe   ; host pointer / scratch
    clc
    adc #$3e
    sta $fa   ; status / pattern
    lda $ff   ; host pointer high / scratch
    adc #$00
    sta $fb   ; bank count
    ldy #$10

; Install the move loop at $0100
sym_savecopy:
    lda ($fa),y   ; status / pattern
    sta $0100,y
    dey
    bpl $3f23
    sec
    lda $fe   ; host pointer / scratch
    sbc #$09
    sta $fa   ; status / pattern
    lda $ff   ; host pointer high / scratch
    sbc #$01
    sta $fb   ; bank count
    lda #$00
    sta $fc   ; test cursor / scratch
    lda #$3e
    sta $fd
    ldx #$0f
    ldy #$00
    jmp $0100

; Position-independent loop copied to the bottom of the stack
sym_copycode:
    dey
    lda ($fa),y   ; status / pattern
    sta ($fc),y   ; test cursor / scratch
    tya
    bne $3f47
    dec $fb   ; bank count
    dec $fd
    dex
    bne $3f47
    plp
    rts

; Trailing three-byte entry called from BASIC
sym_copyend:
    clc
    bcc $3f00
.here

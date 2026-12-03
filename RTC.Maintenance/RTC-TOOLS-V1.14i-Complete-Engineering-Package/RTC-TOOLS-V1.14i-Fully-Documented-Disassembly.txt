; RTC-TOOLS V1.14i - COMPLETE DOCUMENTED DISASSEMBLY
; Source binary: RTC-TOOLS-V1.14i_UTC_CUSTOM_REPEAT_RELEASE_FIX.prg
; Load address: $0801; last byte: $544E; payload: 19534 bytes
;
; This listing uses recursive code tracing from the program entry and known
; internal entry points. Bytes not proven reachable as code are emitted as
; .byte/.text data so every byte in the PRG is represented exactly once.
; Labels beginning L_ are mechanically generated branch/call targets.
; STR_ labels identify printable NUL-terminated strings.
;
; Important C64/KERNAL locations:
;   $00A2  jiffy clock low byte
;   $00C5  current physical key matrix code
;   $00C6  keyboard buffer count
;   $028A  KERNAL repeat flag
;   $D020  VIC-II border color
;   $D021  VIC-II background color
;   $DF1C  Ultimate command interface status/control
;   $DF1D  Ultimate command interface data
;   $FFCF  KERNAL CHRIN
;   $FFD2  KERNAL CHROUT
;   $FFE4  KERNAL GETIN

$0801  0B 08 0A 00 9E                                   .byte $0B,$08,$0A,$00,$9E

STR_0806:
$0806            .text "2080",0
$080B  11 08 14 00 80 00 00 00 00 00 00 00 00 00 00 00  .byte $11,$08,$14,$00,$80,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$081B  00 00 00 00 00                                   .byte $00,$00,$00,$00,$00

PROGRAM_ENTRY:
; Machine-language entry after the BASIC SYS stub. Initializes machine/video state, internal variables, config state, reference time, and proceeds into the main program.
$0820  D8        CLD                     
$0821  A9 00     LDA #$00                
$0823  8D 20 D0  STA $D020                ; VIC-II border color
$0826  8D 21 D0  STA $D021                ; VIC-II background color
$0829  A9 01     LDA #$01                
$082B  8D 86 02  STA $0286               
$082E  20 45 08  JSR L_0845              
$0831  20 F9 0A  JSR L_0AF9              
$0834  20 2D 0D  JSR L_0D2D              
$0837  4C E1 0E  JMP L_0EE1              

L_083A:
; Called/jumped from: $40AA
$083A  A9 0E     LDA #$0E                
$083C  8D 86 02  STA $0286               
$083F  A9 93     LDA #$93                
$0841  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0844  60        RTS                     

L_0845:
; Called/jumped from: $082E
$0845  AD A6 02  LDA $02A6               
$0848  D0 03     BNE L_084D              
$084A  4C 5D 08  JMP L_085D              

L_084D:
$084D  A9 01     LDA #$01                
$084F  8D 2A 3D  STA $3D2A               
$0852  A9 32     LDA #$32                
$0854  8D 2B 3D  STA $3D2B               
$0857  A9 33     LDA #$33                
$0859  8D 2C 3D  STA $3D2C               
$085C  60        RTS                     

L_085D:
; Called/jumped from: $084A
$085D  A9 00     LDA #$00                
$085F  8D 2A 3D  STA $3D2A               
$0862  A9 3C     LDA #$3C                
$0864  8D 2B 3D  STA $3D2B               
$0867  A9 3D     LDA #$3D                
$0869  8D 2C 3D  STA $3D2C               
$086C  60        RTS                     

L_086D:
; Called/jumped from: $0D35, $09AF, $08F6
$086D  A9 93     LDA #$93                
$086F  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0872  60        RTS                     

SET_CURSOR:
; Common screen-position helper. Receives row/column coordinates and positions the C64 cursor without disturbing higher-level screen logic.
; Called/jumped from: $4315, $4329, $4793, $14A0, $15BB, $15CC, $1347, $10CE, $08E7, $170A, $4302, $14D1, $0D4B, $0EF1, $0F00, $0F0E, $0F1C, $0F2A, $0F38, $0F46
$0873  18        CLC                     
$0874  20 F0 FF  JSR $FFF0               
$0877  60        RTS                     

L_0878:
; Called/jumped from: $0895, $134A
$0878  A0 00     LDY #$00                

L_087A:
; Called/jumped from: $088D
$087A  B1 FB     LDA ($FB),Y             
$087C  D0 03     BNE L_0881              
$087E  4C 90 08  JMP L_0890              

L_0881:
$0881  98        TYA                     
$0882  48        PHA                     
$0883  B1 FB     LDA ($FB),Y             
$0885  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0888  68        PLA                     
$0889  A8        TAY                     
$088A  C8        INY                     
$088B  F0 03     BEQ L_0890              
$088D  4C 7A 08  JMP L_087A              

L_0890:
; Called/jumped from: $087E
$0890  60        RTS                     

PRINT_ZSTRING_XY:
; Common zero-terminated string printer. X/Y supply the string address; characters are emitted until the terminator.
; Called/jumped from: $431C, $15D3, $10D5, $4338, $4352, $14D8, $0D52, $0F07, $0F15, $0F23, $0F31, $0F3F, $0F4D, $0F5B, $15ED, $15F7, $1839, $1840, $14F8, $150D
$0891  86 FB     STX $FB                 
$0893  84 FC     STY $FC                 
$0895  4C 78 08  JMP L_0878              

L_0898:
; Called/jumped from: $08EA
$0898  A0 00     LDY #$00                

L_089A:
; Called/jumped from: $08AE
$089A  CC E2 3C  CPY $3CE2               
$089D  D0 03     BNE L_08A2              
$089F  4C B1 08  JMP L_08B1              

L_08A2:
$08A2  98        TYA                     
$08A3  48        PHA                     
$08A4  B1 FB     LDA ($FB),Y             
$08A6  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$08A9  68        PLA                     
$08AA  A8        TAY                     
$08AB  C8        INY                     
$08AC  F0 03     BEQ L_08B1              
$08AE  4C 9A 08  JMP L_089A              

L_08B1:
; Called/jumped from: $089F
$08B1  60        RTS                     
$08B2  86 FB 84 FC 8D E2 3C 4C 98 08                    .byte $86,$FB,$84,$FC,$8D,$E2,$3C,$4C,$98,$08

L_08BC:
; Called/jumped from: $0EF4, $09B9, $0A08, $0900, $093B, $094E
$08BC  A9 1E     LDA #$1E                
$08BE  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$08C1  A9 20     LDA #$20                
$08C3  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$08C6  A2 26     LDX #$26                

L_08C8:
; Called/jumped from: $08D0
$08C8  A9 C0     LDA #$C0                
$08CA  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$08CD  CA        DEX                     
$08CE  F0 03     BEQ L_08D3              
$08D0  4C C8 08  JMP L_08C8              

L_08D3:
$08D3  A9 0D     LDA #$0D                
$08D5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$08D8  60        RTS                     

PRINT_CENTERED:
; Centered-message helper. Uses the supplied string length and row to calculate the left column on a 40-column screen, then prints the message.
; Called/jumped from: $1724, $1739, $09D0, $09E7, $09FE, $0917, $0931, $161D
$08D9  8E E3 3C  STX $3CE3               
$08DC  A9 28     LDA #$28                
$08DE  38        SEC                     
$08DF  ED E2 3C  SBC $3CE2               
$08E2  4A        LSR A                   
$08E3  A8        TAY                     
$08E4  AE E3 3C  LDX $3CE3               
$08E7  20 73 08  JSR SET_CURSOR          
$08EA  4C 98 08  JMP L_0898              

L_08ED:
; Called/jumped from: $2CD4, $158F, $1018, $147F, $1087, $1437, $1531, $162A, $411F, $1686, $4295
$08ED  8E E5 3C  STX $3CE5               
$08F0  8C E6 3C  STY $3CE6               
$08F3  8D E7 3C  STA $3CE7               
$08F6  20 6D 08  JSR L_086D              
$08F9  A2 00     LDX #$00                
$08FB  A0 00     LDY #$00                
$08FD  20 73 08  JSR SET_CURSOR          
$0900  20 BC 08  JSR L_08BC              
$0903  A9 05     LDA #$05                
$0905  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0908  A2 F8     LDX #$F8                
$090A  A0 4D     LDY #$4D                
$090C  A9 10     LDA #$10                
$090E  86 FB     STX $FB                 
$0910  84 FC     STY $FC                 
$0912  8D E2 3C  STA $3CE2               
$0915  A2 01     LDX #$01                
$0917  20 D9 08  JSR PRINT_CENTERED      
$091A  A9 9E     LDA #$9E                
$091C  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$091F  AD E5 3C  LDA $3CE5               
$0922  85 FB     STA $FB                 
$0924  AD E6 3C  LDA $3CE6               
$0927  85 FC     STA $FC                 
$0929  AD E7 3C  LDA $3CE7               
$092C  8D E2 3C  STA $3CE2               
$092F  A2 02     LDX #$02                
$0931  20 D9 08  JSR PRINT_CENTERED      
$0934  A2 03     LDX #$03                
$0936  A0 00     LDY #$00                
$0938  20 73 08  JSR SET_CURSOR          
$093B  20 BC 08  JSR L_08BC              
$093E  A9 05     LDA #$05                
$0940  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0943  20 47 09  JSR L_0947              
$0946  60        RTS                     

L_0947:
; Called/jumped from: $173C, $0A10, $0943, $12EB
$0947  A2 17     LDX #$17                
$0949  A0 00     LDY #$00                
$094B  20 73 08  JSR SET_CURSOR          
$094E  20 BC 08  JSR L_08BC              
$0951  20 5A 09  JSR L_095A              
$0954  A9 05     LDA #$05                
$0956  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0959  60        RTS                     

L_095A:
; Called/jumped from: $0A38, $0951
$095A  A9 01     LDA #$01                
$095C  8D 93 DB  STA $DB93               
$095F  8D 94 DB  STA $DB94               
$0962  8D 95 DB  STA $DB95               
$0965  8D 96 DB  STA $DB96               
$0968  AD 2A 3D  LDA $3D2A               
$096B  D0 03     BNE L_0970              
$096D  4C 8E 09  JMP L_098E              

L_0970:
$0970  A9 20     LDA #$20                
$0972  8D 93 07  STA $0793               
$0975  A9 50     LDA #$50                
$0977  20 7A 0A  JSR L_0A7A              
$097A  8D 94 07  STA $0794               
$097D  A9 41     LDA #$41                
$097F  20 7A 0A  JSR L_0A7A              
$0982  8D 95 07  STA $0795               
$0985  A9 4C     LDA #$4C                
$0987  20 7A 0A  JSR L_0A7A              
$098A  8D 96 07  STA $0796               
$098D  60        RTS                     

L_098E:
; Called/jumped from: $096D
$098E  A9 4E     LDA #$4E                
$0990  20 7A 0A  JSR L_0A7A              
$0993  8D 93 07  STA $0793               
$0996  A9 54     LDA #$54                
$0998  20 7A 0A  JSR L_0A7A              
$099B  8D 94 07  STA $0794               
$099E  A9 53     LDA #$53                
$09A0  20 7A 0A  JSR L_0A7A              
$09A3  8D 95 07  STA $0795               
$09A6  A9 43     LDA #$43                
$09A8  20 7A 0A  JSR L_0A7A              
$09AB  8D 96 07  STA $0796               
$09AE  60        RTS                     

L_09AF:
; Called/jumped from: $0EE4
$09AF  20 6D 08  JSR L_086D              
$09B2  A2 00     LDX #$00                
$09B4  A0 00     LDY #$00                
$09B6  20 73 08  JSR SET_CURSOR          
$09B9  20 BC 08  JSR L_08BC              
$09BC  A9 05     LDA #$05                
$09BE  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$09C1  A2 F8     LDX #$F8                
$09C3  A0 4D     LDY #$4D                
$09C5  A9 10     LDA #$10                
$09C7  86 FB     STX $FB                 
$09C9  84 FC     STY $FC                 
$09CB  8D E2 3C  STA $3CE2               
$09CE  A2 01     LDX #$01                
$09D0  20 D9 08  JSR PRINT_CENTERED      
$09D3  A9 9E     LDA #$9E                
$09D5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$09D8  A2 53     LDX #$53                
$09DA  A0 35     LDY #$35                
$09DC  A9 12     LDA #$12                
$09DE  86 FB     STX $FB                 
$09E0  84 FC     STY $FC                 
$09E2  8D E2 3C  STA $3CE2               
$09E5  A2 02     LDX #$02                
$09E7  20 D9 08  JSR PRINT_CENTERED      
$09EA  A9 05     LDA #$05                
$09EC  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$09EF  A2 66     LDX #$66                
$09F1  A0 35     LDY #$35                
$09F3  A9 19     LDA #$19                
$09F5  86 FB     STX $FB                 
$09F7  84 FC     STY $FC                 
$09F9  8D E2 3C  STA $3CE2               
$09FC  A2 03     LDX #$03                
$09FE  20 D9 08  JSR PRINT_CENTERED      
$0A01  A2 04     LDX #$04                
$0A03  A0 00     LDY #$00                
$0A05  20 73 08  JSR SET_CURSOR          
$0A08  20 BC 08  JSR L_08BC              
$0A0B  A9 05     LDA #$05                
$0A0D  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0A10  20 47 09  JSR L_0947              
$0A13  60        RTS                     

DELAY_OR_SCREEN_HELPER:
; Called/jumped from: $478C, $4257, $425C, $0AE5, $10F1, $10F6, $10FB, $1100, $1105, $31E9, $31EE, $31F3, $31F8, $31FD, $3202, $3121, $3126, $11D9, $168E, $16A1
$0A14  8D E4 3C  STA $3CE4               
$0A17  20 3C 0A  JSR L_0A3C              
$0A1A  A0 00     LDY #$00                
$0A1C  A9 20     LDA #$20                

L_0A1E:
; Called/jumped from: $0A2B
$0A1E  91 FB     STA ($FB),Y             
$0A20  A9 01     LDA #$01                
$0A22  91 FD     STA ($FD),Y             
$0A24  A9 20     LDA #$20                
$0A26  C8        INY                     
$0A27  C0 28     CPY #$28                
$0A29  F0 03     BEQ L_0A2E              
$0A2B  4C 1E 0A  JMP L_0A1E              

L_0A2E:
$0A2E  AD E4 3C  LDA $3CE4               
$0A31  C9 16     CMP #$16                
$0A33  F0 03     BEQ L_0A38              
$0A35  4C 3B 0A  JMP L_0A3B              

L_0A38:
$0A38  20 5A 09  JSR L_095A              

L_0A3B:
; Called/jumped from: $0A35
$0A3B  60        RTS                     

L_0A3C:
; Called/jumped from: $0A17
$0A3C  8D E4 3C  STA $3CE4               
$0A3F  A9 00     LDA #$00                
$0A41  85 FB     STA $FB                 
$0A43  A9 04     LDA #$04                
$0A45  85 FC     STA $FC                 
$0A47  A9 00     LDA #$00                
$0A49  85 FD     STA $FD                 
$0A4B  A9 D8     LDA #$D8                
$0A4D  85 FE     STA $FE                 
$0A4F  AE E4 3C  LDX $3CE4               
$0A52  D0 03     BNE L_0A57              
$0A54  4C 79 0A  JMP L_0A79              

L_0A57:
; Called/jumped from: $0A76
$0A57  18        CLC                     
$0A58  A5 FB     LDA $FB                 
$0A5A  69 28     ADC #$28                
$0A5C  85 FB     STA $FB                 
$0A5E  B0 03     BCS L_0A63              
$0A60  4C 65 0A  JMP L_0A65              

L_0A63:
$0A63  E6 FC     INC $FC                 

L_0A65:
; Called/jumped from: $0A60
$0A65  18        CLC                     
$0A66  A5 FD     LDA $FD                 
$0A68  69 28     ADC #$28                
$0A6A  85 FD     STA $FD                 
$0A6C  B0 03     BCS L_0A71              
$0A6E  4C 73 0A  JMP L_0A73              

L_0A71:
$0A71  E6 FE     INC $FE                 

L_0A73:
; Called/jumped from: $0A6E
$0A73  CA        DEX                     
$0A74  F0 03     BEQ L_0A79              
$0A76  4C 57 0A  JMP L_0A57              

L_0A79:
; Called/jumped from: $0A54
$0A79  60        RTS                     

L_0A7A:
; Called/jumped from: $0C4A, $2ED3, $0977, $097F, $0987, $0990, $0998, $09A0, $09A8, $2F58, $2F65, $0C6E, $131A, $3335
$0A7A  C9 41     CMP #$41                
$0A7C  B0 03     BCS L_0A81              
$0A7E  4C 8B 0A  JMP L_0A8B              

L_0A81:
$0A81  C9 5B     CMP #$5B                
$0A83  90 03     BCC L_0A88              
$0A85  4C 8B 0A  JMP L_0A8B              

L_0A88:
$0A88  38        SEC                     
$0A89  E9 40     SBC #$40                

L_0A8B:
; Called/jumped from: $0A7E, $0A85
$0A8B  60        RTS                     

L_0A8C:
; Called/jumped from: $0AF6, $0A91
$0A8C  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$0A8F  F0 03     BEQ L_0A94              
$0A91  4C 8C 0A  JMP L_0A8C              

L_0A94:
; Called/jumped from: $0A99
$0A94  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$0A97  D0 03     BNE L_0A9C              
$0A99  4C 94 0A  JMP L_0A94              

L_0A9C:
$0A9C  60        RTS                     

L_0A9D:
; Called/jumped from: $1130, $1154, $1178, $11CD
$0A9D  A9 0F     LDA #$0F                
$0A9F  AE A6 02  LDX $02A6               
$0AA2  D0 03     BNE L_0AA7              
$0AA4  4C A9 0A  JMP L_0AA9              

L_0AA7:
$0AA7  A9 0D     LDA #$0D                

L_0AA9:
; Called/jumped from: $0AA4
$0AA9  8D 2E 3D  STA $3D2E               
$0AAC  A5 A2     LDA $A2                  ; jiffy clock low byte
$0AAE  8D 2D 3D  STA $3D2D               

L_0AB1:
; Called/jumped from: $0ABC
$0AB1  A5 A2     LDA $A2                  ; jiffy clock low byte
$0AB3  38        SEC                     
$0AB4  ED 2D 3D  SBC $3D2D               
$0AB7  CD 2E 3D  CMP $3D2E               
$0ABA  B0 03     BCS L_0ABF              
$0ABC  4C B1 0A  JMP L_0AB1              

L_0ABF:
$0ABF  60        RTS                     

L_0AC0:
; Called/jumped from: $11C7, $1226
$0AC0  A9 06     LDA #$06                
$0AC2  AE A6 02  LDX $02A6               
$0AC5  D0 03     BNE L_0ACA              
$0AC7  4C CC 0A  JMP L_0ACC              

L_0ACA:
$0ACA  A9 05     LDA #$05                

L_0ACC:
; Called/jumped from: $0AC7
$0ACC  8D 2E 3D  STA $3D2E               
$0ACF  A5 A2     LDA $A2                  ; jiffy clock low byte
$0AD1  8D 2D 3D  STA $3D2D               

L_0AD4:
; Called/jumped from: $0ADF
$0AD4  A5 A2     LDA $A2                  ; jiffy clock low byte
$0AD6  38        SEC                     
$0AD7  ED 2D 3D  SBC $3D2D               
$0ADA  CD 2E 3D  CMP $3D2E               
$0ADD  B0 03     BCS L_0AE2              
$0ADF  4C D4 0A  JMP L_0AD4              

L_0AE2:
$0AE2  60        RTS                     

L_0AE3:
; Called/jumped from: $173F, $1620, $1527, $1586, $107D, $1476, $1450, $154A, $1643, $167D, $12EE
$0AE3  A9 18     LDA #$18                
$0AE5  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$0AE8  A2 18     LDX #$18                
$0AEA  A0 07     LDY #$07                
$0AEC  20 73 08  JSR SET_CURSOR          
$0AEF  A2 60     LDX #$60                
$0AF1  A0 36     LDY #$36                
$0AF3  20 91 08  JSR PRINT_ZSTRING_XY    
$0AF6  4C 8C 0A  JMP L_0A8C              

L_0AF9:
; Called/jumped from: $0831
$0AF9  A9 00     LDA #$00                
$0AFB  8D D6 3D  STA $3DD6               
$0AFE  8D D2 3D  STA $3DD2               
$0B01  8D D3 3D  STA $3DD3               
$0B04  8D D4 3D  STA $3DD4               
$0B07  8D D5 3D  STA $3DD5               
$0B0A  8D 30 3D  STA $3D30               
$0B0D  8D 33 3D  STA $3D33               
$0B10  8D 2F 3D  STA $3D2F               
$0B13  A9 01     LDA #$01                
$0B15  8D E8 3C  STA $3CE8               
$0B18  A9 1A     LDA #$1A                
$0B1A  8D E9 3C  STA $3CE9               
$0B1D  A9 08     LDA #$08                
$0B1F  8D EA 3C  STA $3CEA               
$0B22  A9 11     LDA #$11                
$0B24  8D EB 3C  STA $3CEB               
$0B27  A9 0C     LDA #$0C                
$0B29  8D EC 3C  STA $3CEC               
$0B2C  A9 00     LDA #$00                
$0B2E  8D ED 3C  STA $3CED               
$0B31  8D EE 3C  STA $3CEE               
$0B34  A2 00     LDX #$00                

L_0B36:
; Called/jumped from: $0B40
$0B36  A9 20     LDA #$20                
$0B38  9D 10 3D  STA $3D10,X             
$0B3B  E8        INX                     
$0B3C  E0 18     CPX #$18                
$0B3E  F0 03     BEQ L_0B43              
$0B40  4C 36 0B  JMP L_0B36              

L_0B43:
$0B43  60        RTS                     

L_0B44:
; Called/jumped from: $0EE7, $1592, $0FAE, $1553
$0B44  AD E8 3C  LDA $3CE8               
$0B47  8D EF 3C  STA $3CEF               
$0B4A  AD E9 3C  LDA $3CE9               
$0B4D  8D F0 3C  STA $3CF0               
$0B50  AD EA 3C  LDA $3CEA               
$0B53  8D F1 3C  STA $3CF1               
$0B56  AD EB 3C  LDA $3CEB               
$0B59  8D F2 3C  STA $3CF2               
$0B5C  AD EC 3C  LDA $3CEC               
$0B5F  8D F3 3C  STA $3CF3               
$0B62  AD ED 3C  LDA $3CED               
$0B65  8D F4 3C  STA $3CF4               
$0B68  AD EE 3C  LDA $3CEE               
$0B6B  8D F5 3C  STA $3CF5               
$0B6E  20 A0 0B  JSR L_0BA0              
$0B71  60        RTS                     

L_0B72:
; Called/jumped from: $14FE
$0B72  AD DB 3D  LDA $3DDB               
$0B75  8D EF 3C  STA $3CEF               
$0B78  AD DC 3D  LDA $3DDC               
$0B7B  8D F0 3C  STA $3CF0               
$0B7E  AD DD 3D  LDA $3DDD               
$0B81  8D F1 3C  STA $3CF1               
$0B84  AD DE 3D  LDA $3DDE               
$0B87  8D F2 3C  STA $3CF2               
$0B8A  AD DF 3D  LDA $3DDF               
$0B8D  8D F3 3C  STA $3CF3               
$0B90  AD E0 3D  LDA $3DE0               
$0B93  8D F4 3C  STA $3CF4               
$0B96  AD E1 3D  LDA $3DE1               
$0B99  8D F5 3C  STA $3CF5               
$0B9C  20 A0 0B  JSR L_0BA0              
$0B9F  60        RTS                     

L_0BA0:
; Called/jumped from: $0B6E, $0B9C
$0BA0  AD EF 3C  LDA $3CEF               
$0BA3  0A        ASL A                   
$0BA4  0A        ASL A                   
$0BA5  AA        TAX                     
$0BA6  A0 00     LDY #$00                

L_0BA8:
; Called/jumped from: $0BB4
$0BA8  BD 7B 3C  LDA $3C7B,X             
$0BAB  99 F7 3C  STA $3CF7,Y             
$0BAE  E8        INX                     
$0BAF  C8        INY                     
$0BB0  C0 04     CPY #$04                
$0BB2  F0 03     BEQ L_0BB7              
$0BB4  4C A8 0B  JMP L_0BA8              

L_0BB7:
$0BB7  A9 20     LDA #$20                
$0BB9  8D FB 3C  STA $3CFB               
$0BBC  AD F1 3C  LDA $3CF1               
$0BBF  A2 05     LDX #$05                
$0BC1  20 15 0C  JSR L_0C15              
$0BC4  A9 2F     LDA #$2F                
$0BC6  8D FE 3C  STA $3CFE               
$0BC9  AD F2 3C  LDA $3CF2               
$0BCC  A2 08     LDX #$08                
$0BCE  20 15 0C  JSR L_0C15              
$0BD1  A9 2F     LDA #$2F                
$0BD3  8D 01 3D  STA $3D01               
$0BD6  A9 32     LDA #$32                
$0BD8  8D 02 3D  STA $3D02               
$0BDB  A9 30     LDA #$30                
$0BDD  8D 03 3D  STA $3D03               
$0BE0  AD F0 3C  LDA $3CF0               
$0BE3  A2 0D     LDX #$0D                
$0BE5  20 15 0C  JSR L_0C15              
$0BE8  A9 20     LDA #$20                
$0BEA  8D 06 3D  STA $3D06               
$0BED  AD F3 3C  LDA $3CF3               
$0BF0  A2 10     LDX #$10                
$0BF2  20 15 0C  JSR L_0C15              
$0BF5  A9 3A     LDA #$3A                
$0BF7  8D 09 3D  STA $3D09               
$0BFA  AD F4 3C  LDA $3CF4               
$0BFD  A2 13     LDX #$13                
$0BFF  20 15 0C  JSR L_0C15              
$0C02  A9 3A     LDA #$3A                
$0C04  8D 0C 3D  STA $3D0C               
$0C07  AD F5 3C  LDA $3CF5               
$0C0A  A2 16     LDX #$16                
$0C0C  20 15 0C  JSR L_0C15              
$0C0F  A9 00     LDA #$00                
$0C11  8D 0F 3D  STA $3D0F               
$0C14  60        RTS                     

L_0C15:
; Called/jumped from: $0BC1, $0BCE, $0BE5, $0BF2, $0BFF, $0C0C
$0C15  8D 0E 40  STA $400E               
$0C18  A0 00     LDY #$00                

L_0C1A:
; Called/jumped from: $0C2D
$0C1A  AD 0E 40  LDA $400E               
$0C1D  C9 0A     CMP #$0A                
$0C1F  B0 03     BCS L_0C24              
$0C21  4C 30 0C  JMP L_0C30              

L_0C24:
$0C24  38        SEC                     
$0C25  E9 0A     SBC #$0A                
$0C27  8D 0E 40  STA $400E               
$0C2A  C8        INY                     
$0C2B  F0 03     BEQ L_0C30              
$0C2D  4C 1A 0C  JMP L_0C1A              

L_0C30:
; Called/jumped from: $0C21
$0C30  98        TYA                     
$0C31  18        CLC                     
$0C32  69 30     ADC #$30                
$0C34  9D F7 3C  STA $3CF7,X             
$0C37  E8        INX                     
$0C38  AD 0E 40  LDA $400E               
$0C3B  18        CLC                     
$0C3C  69 30     ADC #$30                
$0C3E  9D F7 3C  STA $3CF7,X             
$0C41  60        RTS                     

L_0C42:
; Called/jumped from: $0EEA
$0C42  A2 00     LDX #$00                

L_0C44:
; Called/jumped from: $0C5A
$0C44  BD F7 3C  LDA $3CF7,X             
$0C47  9D 10 3D  STA $3D10,X             
$0C4A  20 7A 0A  JSR L_0A7A              
$0C4D  9D D0 04  STA $04D0,X             
$0C50  A9 01     LDA #$01                
$0C52  9D D0 D8  STA $D8D0,X             
$0C55  E8        INX                     
$0C56  E0 18     CPX #$18                
$0C58  F0 03     BEQ L_0C5D              
$0C5A  4C 44 0C  JMP L_0C44              

L_0C5D:
$0C5D  60        RTS                     

L_0C5E:
; Called/jumped from: $0FB1
$0C5E  A2 00     LDX #$00                

L_0C60:
; Called/jumped from: $0C7E
$0C60  BD F7 3C  LDA $3CF7,X             
$0C63  DD 10 3D  CMP $3D10,X             
$0C66  D0 03     BNE L_0C6B              
$0C68  4C 79 0C  JMP L_0C79              

L_0C6B:
$0C6B  9D 10 3D  STA $3D10,X             
$0C6E  20 7A 0A  JSR L_0A7A              
$0C71  9D D0 04  STA $04D0,X             
$0C74  A9 01     LDA #$01                
$0C76  9D D0 D8  STA $D8D0,X             

L_0C79:
; Called/jumped from: $0C68
$0C79  E8        INX                     
$0C7A  E0 18     CPX #$18                
$0C7C  F0 03     BEQ L_0C81              
$0C7E  4C 60 0C  JMP L_0C60              

L_0C81:
$0C81  60        RTS                     

L_0C82:
; Called/jumped from: $0F96
$0C82  EE EE 3C  INC $3CEE               
$0C85  AD EE 3C  LDA $3CEE               
$0C88  C9 3C     CMP #$3C                
$0C8A  B0 03     BCS L_0C8F              
$0C8C  4C 0D 0D  JMP L_0D0D              

L_0C8F:
$0C8F  A9 00     LDA #$00                
$0C91  8D EE 3C  STA $3CEE               
$0C94  EE ED 3C  INC $3CED               
$0C97  AD ED 3C  LDA $3CED               
$0C9A  C9 3C     CMP #$3C                
$0C9C  B0 03     BCS L_0CA1              
$0C9E  4C 0D 0D  JMP L_0D0D              

L_0CA1:
$0CA1  A9 00     LDA #$00                
$0CA3  8D ED 3C  STA $3CED               
$0CA6  EE EC 3C  INC $3CEC               
$0CA9  AD EC 3C  LDA $3CEC               
$0CAC  C9 18     CMP #$18                
$0CAE  B0 03     BCS L_0CB3              
$0CB0  4C 0D 0D  JMP L_0D0D              

L_0CB3:
$0CB3  A9 00     LDA #$00                
$0CB5  8D EC 3C  STA $3CEC               
$0CB8  EE E8 3C  INC $3CE8               
$0CBB  AD E8 3C  LDA $3CE8               
$0CBE  C9 07     CMP #$07                
$0CC0  B0 03     BCS L_0CC5              
$0CC2  4C CA 0C  JMP L_0CCA              

L_0CC5:
$0CC5  A9 00     LDA #$00                
$0CC7  8D E8 3C  STA $3CE8               

L_0CCA:
; Called/jumped from: $0CC2
$0CCA  20 0E 0D  JSR L_0D0E              
$0CCD  AD EB 3C  LDA $3CEB               
$0CD0  18        CLC                     
$0CD1  69 01     ADC #$01                
$0CD3  CD F6 3C  CMP $3CF6               
$0CD6  B0 03     BCS L_0CDB              
$0CD8  4C 0A 0D  JMP L_0D0A              

L_0CDB:
$0CDB  D0 03     BNE L_0CE0              
$0CDD  4C 0A 0D  JMP L_0D0A              

L_0CE0:
$0CE0  A9 01     LDA #$01                
$0CE2  8D EB 3C  STA $3CEB               
$0CE5  EE EA 3C  INC $3CEA               
$0CE8  AD EA 3C  LDA $3CEA               
$0CEB  C9 0D     CMP #$0D                
$0CED  B0 03     BCS L_0CF2              
$0CEF  4C 0D 0D  JMP L_0D0D              

L_0CF2:
$0CF2  A9 01     LDA #$01                
$0CF4  8D EA 3C  STA $3CEA               
$0CF7  EE E9 3C  INC $3CE9               
$0CFA  AD E9 3C  LDA $3CE9               
$0CFD  C9 64     CMP #$64                
$0CFF  B0 03     BCS L_0D04              
$0D01  4C 0D 0D  JMP L_0D0D              

L_0D04:
$0D04  A9 00     LDA #$00                
$0D06  8D E9 3C  STA $3CE9               
$0D09  60        RTS                     

L_0D0A:
; Called/jumped from: $0CD8, $0CDD
$0D0A  8D EB 3C  STA $3CEB               

L_0D0D:
; Called/jumped from: $0C8C, $0C9E, $0CB0, $0CEF, $0D01
$0D0D  60        RTS                     

L_0D0E:
; Called/jumped from: $0CCA, $2616
$0D0E  AE EA 3C  LDX $3CEA               
$0D11  CA        DEX                     
$0D12  BD AC 3C  LDA $3CAC,X             
$0D15  8D F6 3C  STA $3CF6               
$0D18  E0 01     CPX #$01                
$0D1A  F0 03     BEQ L_0D1F              
$0D1C  4C 2C 0D  JMP L_0D2C              

L_0D1F:
$0D1F  AD E9 3C  LDA $3CE9               
$0D22  29 03     AND #$03                
$0D24  F0 03     BEQ L_0D29              
$0D26  4C 2C 0D  JMP L_0D2C              

L_0D29:
$0D29  EE F6 3C  INC $3CF6               

L_0D2C:
; Called/jumped from: $0D1C, $0D26
$0D2C  60        RTS                     

L_0D2D:
; Called/jumped from: $0834
$0D2D  A9 00     LDA #$00                
$0D2F  8D 20 D0  STA $D020                ; VIC-II border color
$0D32  8D 21 D0  STA $D021                ; VIC-II background color
$0D35  20 6D 08  JSR L_086D              
$0D38  EA        NOP                     
$0D39  EA        NOP                     
$0D3A  EA        NOP                     
$0D3B  EA        NOP                     
$0D3C  EA        NOP                     
$0D3D  EA        NOP                     
$0D3E  EA        NOP                     
$0D3F  EA        NOP                     
$0D40  EA        NOP                     
$0D41  EA        NOP                     
$0D42  A9 05     LDA #$05                
$0D44  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0D47  A2 0C     LDX #$0C                
$0D49  A0 0E     LDY #$0E                
$0D4B  20 73 08  JSR SET_CURSOR          
$0D4E  A2 80     LDX #$80                
$0D50  A0 35     LDY #$35                
$0D52  20 91 08  JSR PRINT_ZSTRING_XY    
$0D55  20 AD 40  JSR L_40AD              
$0D58  60        RTS                     

L_0D59:
; Called/jumped from: $4107
$0D59  A9 00     LDA #$00                
$0D5B  8D 30 3D  STA $3D30               
$0D5E  8D 31 3D  STA $3D31               
$0D61  8D 33 3D  STA $3D33               
$0D64  20 15 1B  JSR L_1B15              
$0D67  AD D1 3D  LDA $3DD1               
$0D6A  D0 03     BNE L_0D6F              
$0D6C  4C A1 0D  JMP L_0DA1              

L_0D6F:
$0D6F  AD E1 3D  LDA $3DE1               
$0D72  8D 34 3D  STA $3D34               
$0D75  20 5D 0E  JSR L_0E5D              
$0D78  20 15 1B  JSR L_1B15              
$0D7B  AD D1 3D  LDA $3DD1               
$0D7E  D0 03     BNE L_0D83              
$0D80  4C A1 0D  JMP L_0DA1              

L_0D83:
$0D83  AD E1 3D  LDA $3DE1               
$0D86  CD 34 3D  CMP $3D34               
$0D89  D0 03     BNE L_0D8E              
$0D8B  4C A1 0D  JMP L_0DA1              

L_0D8E:
$0D8E  20 B6 0E  JSR L_0EB6              
$0D91  A9 01     LDA #$01                
$0D93  8D 30 3D  STA $3D30               
$0D96  A9 02     LDA #$02                
$0D98  8D 31 3D  STA $3D31               
$0D9B  A9 00     LDA #$00                
$0D9D  8D 33 3D  STA $3D33               
$0DA0  60        RTS                     

L_0DA1:
; Called/jumped from: $0D6C, $0D80, $0D8B
$0DA1  A9 08     LDA #$08                
$0DA3  8D CE 3D  STA $3DCE               

L_0DA6:
; Called/jumped from: $0E54
$0DA6  20 9B 21  JSR L_219B              
$0DA9  AD D1 3D  LDA $3DD1               
$0DAC  D0 03     BNE L_0DB1              
$0DAE  4C FC 0D  JMP L_0DFC              

L_0DB1:
$0DB1  AD D0 3D  LDA $3DD0               
$0DB4  D0 03     BNE L_0DB9              
$0DB6  4C FC 0D  JMP L_0DFC              

L_0DB9:
$0DB9  20 09 23  JSR L_2309              
$0DBC  AD D1 3D  LDA $3DD1               
$0DBF  D0 03     BNE L_0DC4              
$0DC1  4C 4A 0E  JMP L_0E4A              

L_0DC4:
$0DC4  AD E1 3D  LDA $3DE1               
$0DC7  8D 34 3D  STA $3D34               
$0DCA  20 5D 0E  JSR L_0E5D              
$0DCD  20 09 23  JSR L_2309              
$0DD0  AD D1 3D  LDA $3DD1               
$0DD3  D0 03     BNE L_0DD8              
$0DD5  4C 4A 0E  JMP L_0E4A              

L_0DD8:
$0DD8  AD E1 3D  LDA $3DE1               
$0DDB  CD 34 3D  CMP $3D34               
$0DDE  D0 03     BNE L_0DE3              
$0DE0  4C 4A 0E  JMP L_0E4A              

L_0DE3:
$0DE3  AD CE 3D  LDA $3DCE               
$0DE6  8D 32 3D  STA $3D32               
$0DE9  20 B6 0E  JSR L_0EB6              
$0DEC  A9 01     LDA #$01                
$0DEE  8D 30 3D  STA $3D30               
$0DF1  A9 01     LDA #$01                
$0DF3  8D 31 3D  STA $3D31               
$0DF6  A9 00     LDA #$00                
$0DF8  8D 33 3D  STA $3D33               
$0DFB  60        RTS                     

L_0DFC:
; Called/jumped from: $0DAE, $0DB6
$0DFC  20 6F 1D  JSR L_1D6F              
$0DFF  AD D1 3D  LDA $3DD1               
$0E02  D0 03     BNE L_0E07              
$0E04  4C 4A 0E  JMP L_0E4A              

L_0E07:
$0E07  20 C1 1E  JSR L_1EC1              
$0E0A  AD D1 3D  LDA $3DD1               
$0E0D  D0 03     BNE L_0E12              
$0E0F  4C 4A 0E  JMP L_0E4A              

L_0E12:
$0E12  AD E1 3D  LDA $3DE1               
$0E15  8D 34 3D  STA $3D34               
$0E18  20 5D 0E  JSR L_0E5D              
$0E1B  20 C1 1E  JSR L_1EC1              
$0E1E  AD D1 3D  LDA $3DD1               
$0E21  D0 03     BNE L_0E26              
$0E23  4C 4A 0E  JMP L_0E4A              

L_0E26:
$0E26  AD E1 3D  LDA $3DE1               
$0E29  CD 34 3D  CMP $3D34               
$0E2C  D0 03     BNE L_0E31              
$0E2E  4C 4A 0E  JMP L_0E4A              

L_0E31:
$0E31  AD CE 3D  LDA $3DCE               
$0E34  8D 32 3D  STA $3D32               
$0E37  20 B6 0E  JSR L_0EB6              
$0E3A  A9 01     LDA #$01                
$0E3C  8D 30 3D  STA $3D30               
$0E3F  A9 03     LDA #$03                
$0E41  8D 31 3D  STA $3D31               
$0E44  A9 00     LDA #$00                
$0E46  8D 33 3D  STA $3D33               
$0E49  60        RTS                     

L_0E4A:
; Called/jumped from: $0E04, $0DC1, $0E0F, $0DD5, $0E23, $0DE0, $0E2E
$0E4A  EE CE 3D  INC $3DCE               
$0E4D  AD CE 3D  LDA $3DCE               
$0E50  C9 1F     CMP #$1F                
$0E52  B0 03     BCS L_0E57              
$0E54  4C A6 0D  JMP L_0DA6              

L_0E57:
$0E57  A9 01     LDA #$01                
$0E59  8D 33 3D  STA $3D33               
$0E5C  60        RTS                     

L_0E5D:
; Called/jumped from: $0D75, $0DCA, $0E18
$0E5D  A5 A2     LDA $A2                  ; jiffy clock low byte
$0E5F  8D 29 3D  STA $3D29               

L_0E62:
; Called/jumped from: $0E6D
$0E62  A5 A2     LDA $A2                  ; jiffy clock low byte
$0E64  38        SEC                     
$0E65  ED 29 3D  SBC $3D29               
$0E68  CD 2C 3D  CMP $3D2C               
$0E6B  B0 03     BCS L_0E70              
$0E6D  4C 62 0E  JMP L_0E62              

L_0E70:
$0E70  60        RTS                     

L_0E71:
; Called/jumped from: $0EE1, $0FAB
$0E71  AD 30 3D  LDA $3D30               
$0E74  D0 03     BNE L_0E79              
$0E76  4C B5 0E  JMP L_0EB5              

L_0E79:
$0E79  AD 33 3D  LDA $3D33               
$0E7C  F0 03     BEQ L_0E81              
$0E7E  4C B5 0E  JMP L_0EB5              

L_0E81:
$0E81  AD 31 3D  LDA $3D31               
$0E84  C9 02     CMP #$02                
$0E86  D0 03     BNE L_0E8B              
$0E88  4C A7 0E  JMP L_0EA7              

L_0E8B:
$0E8B  AD 32 3D  LDA $3D32               
$0E8E  8D CE 3D  STA $3DCE               
$0E91  AD 31 3D  LDA $3D31               
$0E94  C9 03     CMP #$03                
$0E96  D0 03     BNE L_0E9B              
$0E98  4C A1 0E  JMP L_0EA1              

L_0E9B:
$0E9B  20 09 23  JSR L_2309              
$0E9E  4C AA 0E  JMP L_0EAA              

L_0EA1:
; Called/jumped from: $0E98
$0EA1  20 C1 1E  JSR L_1EC1              
$0EA4  4C AA 0E  JMP L_0EAA              

L_0EA7:
; Called/jumped from: $0E88
$0EA7  20 15 1B  JSR L_1B15              

L_0EAA:
; Called/jumped from: $0E9E, $0EA4
$0EAA  AD D1 3D  LDA $3DD1               
$0EAD  D0 03     BNE L_0EB2              
$0EAF  4C B5 0E  JMP L_0EB5              

L_0EB2:
$0EB2  20 B6 0E  JSR L_0EB6              

L_0EB5:
; Called/jumped from: $0E76, $0E7E, $0EAF
$0EB5  60        RTS                     

L_0EB6:
; Called/jumped from: $0EB2, $0D8E, $0DE9, $0E37
$0EB6  AD DB 3D  LDA $3DDB               
$0EB9  8D E8 3C  STA $3CE8               
$0EBC  AD DC 3D  LDA $3DDC               
$0EBF  8D E9 3C  STA $3CE9               
$0EC2  AD DD 3D  LDA $3DDD               
$0EC5  8D EA 3C  STA $3CEA               
$0EC8  AD DE 3D  LDA $3DDE               
$0ECB  8D EB 3C  STA $3CEB               
$0ECE  AD DF 3D  LDA $3DDF               
$0ED1  8D EC 3C  STA $3CEC               
$0ED4  AD E0 3D  LDA $3DE0               
$0ED7  8D ED 3C  STA $3CED               
$0EDA  AD E1 3D  LDA $3DE1               
$0EDD  8D EE 3C  STA $3CEE               
$0EE0  60        RTS                     

L_0EE1:
; Called/jumped from: $0837, $0FEE, $0FF4, $0FFA, $1000, $1006, $100C, $409D
$0EE1  20 71 0E  JSR L_0E71              
$0EE4  20 AF 09  JSR L_09AF              
$0EE7  20 44 0B  JSR L_0B44              
$0EEA  20 42 0C  JSR L_0C42              
$0EED  A2 06     LDX #$06                
$0EEF  A0 00     LDY #$00                
$0EF1  20 73 08  JSR SET_CURSOR          
$0EF4  20 BC 08  JSR L_08BC              
$0EF7  A9 05     LDA #$05                
$0EF9  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$0EFC  A2 08     LDX #$08                
$0EFE  A0 00     LDY #$00                
$0F00  20 73 08  JSR SET_CURSOR          
$0F03  A2 8C     LDX #$8C                
$0F05  A0 35     LDY #$35                
$0F07  20 91 08  JSR PRINT_ZSTRING_XY    
$0F0A  A2 09     LDX #$09                
$0F0C  A0 00     LDY #$00                
$0F0E  20 73 08  JSR SET_CURSOR          
$0F11  A2 AA     LDX #$AA                
$0F13  A0 35     LDY #$35                
$0F15  20 91 08  JSR PRINT_ZSTRING_XY    
$0F18  A2 0A     LDX #$0A                
$0F1A  A0 00     LDY #$00                
$0F1C  20 73 08  JSR SET_CURSOR          
$0F1F  A2 C4     LDX #$C4                
$0F21  A0 35     LDY #$35                
$0F23  20 91 08  JSR PRINT_ZSTRING_XY    
$0F26  A2 0B     LDX #$0B                
$0F28  A0 00     LDY #$00                
$0F2A  20 73 08  JSR SET_CURSOR          
$0F2D  A2 DC     LDX #$DC                
$0F2F  A0 35     LDY #$35                
$0F31  20 91 08  JSR PRINT_ZSTRING_XY    
$0F34  A2 0C     LDX #$0C                
$0F36  A0 00     LDY #$00                
$0F38  20 73 08  JSR SET_CURSOR          
$0F3B  A2 F1     LDX #$F1                
$0F3D  A0 35     LDY #$35                
$0F3F  20 91 08  JSR PRINT_ZSTRING_XY    
$0F42  A2 0D     LDX #$0D                
$0F44  A0 00     LDY #$00                
$0F46  20 73 08  JSR SET_CURSOR          
$0F49  A2 19     LDX #$19                
$0F4B  A0 36     LDY #$36                
$0F4D  20 91 08  JSR PRINT_ZSTRING_XY    
$0F50  A2 0E     LDX #$0E                
$0F52  A0 00     LDY #$00                
$0F54  20 73 08  JSR SET_CURSOR          
$0F57  A2 2D     LDX #$2D                
$0F59  A0 36     LDY #$36                
$0F5B  20 91 08  JSR PRINT_ZSTRING_XY    
$0F5E  20 7D 40  JSR L_407D              
$0F61  EA        NOP                     
$0F62  EA        NOP                     
$0F63  EA        NOP                     
$0F64  EA        NOP                     
$0F65  EA        NOP                     
$0F66  EA        NOP                     
$0F67  EA        NOP                     
$0F68  EA        NOP                     
$0F69  EA        NOP                     
$0F6A  EA        NOP                     
$0F6B  EA        NOP                     
$0F6C  A5 A2     LDA $A2                  ; jiffy clock low byte
$0F6E  8D 28 3D  STA $3D28               
$0F71  A9 00     LDA #$00                
$0F73  8D 2F 3D  STA $3D2F               

L_0F76:
; Called/jumped from: $0F89, $0FB4, $40A7
$0F76  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$0F79  F0 03     BEQ L_0F7E              
$0F7B  4C B7 0F  JMP L_0FB7              

L_0F7E:
$0F7E  A5 A2     LDA $A2                  ; jiffy clock low byte
$0F80  38        SEC                     
$0F81  ED 28 3D  SBC $3D28               
$0F84  CD 2B 3D  CMP $3D2B               
$0F87  B0 03     BCS L_0F8C              
$0F89  4C 76 0F  JMP L_0F76              

L_0F8C:
$0F8C  AD 28 3D  LDA $3D28               
$0F8F  18        CLC                     
$0F90  6D 2B 3D  ADC $3D2B               
$0F93  8D 28 3D  STA $3D28               
$0F96  20 82 0C  JSR L_0C82              
$0F99  EE 2F 3D  INC $3D2F               
$0F9C  AD 2F 3D  LDA $3D2F               
$0F9F  C9 0F     CMP #$0F                
$0FA1  B0 03     BCS L_0FA6              
$0FA3  4C AE 0F  JMP L_0FAE              

L_0FA6:
$0FA6  A9 00     LDA #$00                
$0FA8  8D 2F 3D  STA $3D2F               
$0FAB  20 71 0E  JSR L_0E71              

L_0FAE:
; Called/jumped from: $0FA3
$0FAE  20 44 0B  JSR L_0B44              
$0FB1  20 5E 0C  JSR L_0C5E              
$0FB4  4C 76 0F  JMP L_0F76              

L_0FB7:
; Called/jumped from: $0F7B
$0FB7  C9 31     CMP #$31                
$0FB9  D0 03     BNE L_0FBE              
$0FBB  4C EB 0F  JMP L_0FEB              

L_0FBE:
$0FBE  C9 32     CMP #$32                
$0FC0  D0 03     BNE L_0FC5              
$0FC2  4C F1 0F  JMP L_0FF1              

L_0FC5:
$0FC5  C9 33     CMP #$33                
$0FC7  D0 03     BNE L_0FCC              
$0FC9  4C F7 0F  JMP L_0FF7              

L_0FCC:
$0FCC  C9 34     CMP #$34                
$0FCE  D0 03     BNE L_0FD3              
$0FD0  4C FD 0F  JMP L_0FFD              

L_0FD3:
$0FD3  C9 35     CMP #$35                
$0FD5  D0 03     BNE L_0FDA              
$0FD7  4C 03 10  JMP L_1003              

L_0FDA:
$0FDA  C9 36     CMP #$36                
$0FDC  D0 03     BNE L_0FE1              
$0FDE  4C 09 10  JMP L_1009              

L_0FE1:
$0FE1  C9 37     CMP #$37                
$0FE3  D0 03     BNE L_0FE8              
$0FE5  4C 9A 40  JMP L_409A              

L_0FE8:
$0FE8  4C A0 40  JMP L_40A0              

L_0FEB:
; Called/jumped from: $0FBB
$0FEB  20 12 10  JSR L_1012              
$0FEE  4C E1 0E  JMP L_0EE1              

L_0FF1:
; Called/jumped from: $0FC2
$0FF1  20 81 10  JSR L_1081              
$0FF4  4C E1 0E  JMP L_0EE1              

L_0FF7:
; Called/jumped from: $0FC9
$0FF7  20 31 14  JSR L_1431              
$0FFA  4C E1 0E  JMP L_0EE1              

L_0FFD:
; Called/jumped from: $0FD0
$0FFD  20 A1 2B  JSR SET_DATETIME_ENTRY  
$1000  4C E1 0E  JMP L_0EE1              

L_1003:
; Called/jumped from: $0FD7
$1003  20 2B 15  JSR L_152B              
$1006  4C E1 0E  JMP L_0EE1              

L_1009:
; Called/jumped from: $0FDE
$1009  20 24 16  JSR L_1624              
$100C  4C E1 0E  JMP L_0EE1              
$100F  4C 3A 08                                         .byte $4C,$3A,$08

L_1012:
; Called/jumped from: $0FEB
$1012  A2 7A     LDX #$7A                
$1014  A0 36     LDY #$36                
$1016  A9 15     LDA #$15                
$1018  20 ED 08  JSR L_08ED              
$101B  A2 05     LDX #$05                
$101D  A0 01     LDY #$01                
$101F  20 73 08  JSR SET_CURSOR          
$1022  A2 90     LDX #$90                
$1024  A0 36     LDY #$36                
$1026  20 91 08  JSR PRINT_ZSTRING_XY    
$1029  A2 06     LDX #$06                
$102B  A0 01     LDY #$01                
$102D  20 73 08  JSR SET_CURSOR          
$1030  A2 B5     LDX #$B5                
$1032  A0 36     LDY #$36                
$1034  20 91 08  JSR PRINT_ZSTRING_XY    
$1037  A2 07     LDX #$07                
$1039  A0 01     LDY #$01                
$103B  20 73 08  JSR SET_CURSOR          
$103E  A2 C7     LDX #$C7                
$1040  A0 36     LDY #$36                
$1042  20 91 08  JSR PRINT_ZSTRING_XY    
$1045  A2 08     LDX #$08                
$1047  A0 01     LDY #$01                
$1049  20 73 08  JSR SET_CURSOR          
$104C  A2 E4     LDX #$E4                
$104E  A0 36     LDY #$36                
$1050  20 91 08  JSR PRINT_ZSTRING_XY    
$1053  A2 09     LDX #$09                
$1055  A0 01     LDY #$01                
$1057  20 73 08  JSR SET_CURSOR          
$105A  A2 F7     LDX #$F7                
$105C  A0 36     LDY #$36                
$105E  20 91 08  JSR PRINT_ZSTRING_XY    
$1061  A2 0A     LDX #$0A                
$1063  A0 01     LDY #$01                
$1065  20 73 08  JSR SET_CURSOR          
$1068  A2 0A     LDX #$0A                
$106A  A0 37     LDY #$37                
$106C  20 91 08  JSR PRINT_ZSTRING_XY    
$106F  A2 0B     LDX #$0B                
$1071  A0 01     LDY #$01                
$1073  20 73 08  JSR SET_CURSOR          
$1076  A2 1C     LDX #$1C                
$1078  A0 37     LDY #$37                
$107A  20 91 08  JSR PRINT_ZSTRING_XY    
$107D  20 E3 0A  JSR L_0AE3              
$1080  60        RTS                     

L_1081:
; Called/jumped from: $0FF1
$1081  A2 3B     LDX #$3B                
$1083  A0 37     LDY #$37                
$1085  A9 16     LDA #$16                
$1087  20 ED 08  JSR L_08ED              
$108A  A9 00     LDA #$00                
$108C  8D D6 3D  STA $3DD6               
$108F  20 3D 40  JSR L_403D              
$1092  A2 05     LDX #$05                
$1094  A0 01     LDY #$01                
$1096  20 73 08  JSR SET_CURSOR          
$1099  A2 9F     LDX #$9F                
$109B  A0 37     LDY #$37                
$109D  20 91 08  JSR PRINT_ZSTRING_XY    
$10A0  A2 07     LDX #$07                
$10A2  A0 01     LDY #$01                
$10A4  20 73 08  JSR SET_CURSOR          
$10A7  A2 BF     LDX #$BF                
$10A9  A0 37     LDY #$37                
$10AB  20 91 08  JSR PRINT_ZSTRING_XY    
$10AE  A2 09     LDX #$09                
$10B0  A0 01     LDY #$01                
$10B2  20 73 08  JSR SET_CURSOR          
$10B5  A2 E1     LDX #$E1                
$10B7  A0 37     LDY #$37                
$10B9  20 91 08  JSR PRINT_ZSTRING_XY    
$10BC  A2 0A     LDX #$0A                
$10BE  A0 01     LDY #$01                
$10C0  20 73 08  JSR SET_CURSOR          
$10C3  A2 07     LDX #$07                
$10C5  A0 38     LDY #$38                
$10C7  20 91 08  JSR PRINT_ZSTRING_XY    

L_10CA:
$10CA  A2 18     LDX #$18                
$10CC  A0 05     LDY #$05                
$10CE  20 73 08  JSR SET_CURSOR          
$10D1  A2 3C     LDX #$3C                
$10D3  A0 53     LDY #$53                
$10D5  20 91 08  JSR PRINT_ZSTRING_XY    

L_10D8:
; Called/jumped from: $10DD, $10EC
$10D8  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$10DB  D0 03     BNE L_10E0              
$10DD  4C D8 10  JMP L_10D8              

L_10E0:
$10E0  C9 4E     CMP #$4E                
$10E2  F0 03     BEQ L_10E7              
$10E4  4C E8 10  JMP L_10E8              

L_10E7:
$10E7  60        RTS                     

L_10E8:
; Called/jumped from: $10E4
$10E8  C9 59     CMP #$59                
$10EA  F0 03     BEQ L_10EF              
$10EC  4C D8 10  JMP L_10D8              

L_10EF:
$10EF  A9 18     LDA #$18                
$10F1  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$10F4  A9 05     LDA #$05                
$10F6  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$10F9  A9 07     LDA #$07                
$10FB  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$10FE  A9 09     LDA #$09                
$1100  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$1103  A9 0A     LDA #$0A                
$1105  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$1108  A2 06     LDX #$06                
$110A  A0 01     LDY #$01                
$110C  20 73 08  JSR SET_CURSOR          
$110F  A2 36     LDX #$36                
$1111  A0 38     LDY #$38                
$1113  20 91 08  JSR PRINT_ZSTRING_XY    
$1116  A9 0D     LDA #$0D                
$1118  8D D9 3D  STA $3DD9               
$111B  20 15 1B  JSR L_1B15              
$111E  AD D1 3D  LDA $3DD1               
$1121  D0 03     BNE L_1126              
$1123  4C 30 11  JMP L_1130              

L_1126:
$1126  20 CB 13  JSR L_13CB              
$1129  A2 9C     LDX #$9C                
$112B  A0 38     LDY #$38                
$112D  20 3E 13  JSR L_133E              

L_1130:
; Called/jumped from: $1123
$1130  20 9D 0A  JSR L_0A9D              
$1133  A2 60     LDX #$60                
$1135  A0 38     LDY #$38                
$1137  20 F2 12  JSR L_12F2              
$113A  A9 01     LDA #$01                
$113C  8D CF 3D  STA $3DCF               
$113F  20 9A 29  JSR L_299A              
$1142  AD D1 3D  LDA $3DD1               
$1145  D0 03     BNE L_114A              
$1147  4C 54 11  JMP L_1154              

L_114A:
$114A  20 FC 13  JSR L_13FC              
$114D  A2 16     LDX #$16                
$114F  A0 39     LDY #$39                
$1151  20 3E 13  JSR L_133E              

L_1154:
; Called/jumped from: $1147
$1154  20 9D 0A  JSR L_0A9D              
$1157  A2 6F     LDX #$6F                
$1159  A0 38     LDY #$38                
$115B  20 F2 12  JSR L_12F2              
$115E  A9 02     LDA #$02                
$1160  8D CF 3D  STA $3DCF               
$1163  20 9A 29  JSR L_299A              
$1166  AD D1 3D  LDA $3DD1               
$1169  D0 03     BNE L_116E              
$116B  4C 78 11  JMP L_1178              

L_116E:
$116E  20 FC 13  JSR L_13FC              
$1171  A2 38     LDX #$38                
$1173  A0 39     LDY #$39                
$1175  20 3E 13  JSR L_133E              

L_1178:
; Called/jumped from: $116B
$1178  20 9D 0A  JSR L_0A9D              
$117B  A2 7E     LDX #$7E                
$117D  A0 38     LDY #$38                
$117F  20 F2 12  JSR L_12F2              
$1182  A9 08     LDA #$08                
$1184  8D CE 3D  STA $3DCE               

L_1187:
; Called/jumped from: $11CA
$1187  20 2C 13  JSR L_132C              
$118A  20 9B 21  JSR L_219B              
$118D  AD D1 3D  LDA $3DD1               
$1190  D0 03     BNE L_1195              
$1192  4C BA 11  JMP L_11BA              

L_1195:
$1195  AD D0 3D  LDA $3DD0               
$1198  D0 03     BNE L_119D              
$119A  4C BA 11  JMP L_11BA              

L_119D:
$119D  EE D2 3D  INC $3DD2               
$11A0  20 09 23  JSR L_2309              
$11A3  AD D1 3D  LDA $3DD1               
$11A6  F0 03     BEQ L_11AB              
$11A8  4C B1 11  JMP L_11B1              

L_11AB:
$11AB  20 7D 13  JSR L_137D              
$11AE  4C BA 11  JMP L_11BA              

L_11B1:
; Called/jumped from: $11A8
$11B1  20 6F 13  JSR L_136F              
$11B4  20 16 14  JSR L_1416              
$11B7  20 53 26  JSR L_2653              

L_11BA:
; Called/jumped from: $1192, $119A, $11AE
$11BA  EE CE 3D  INC $3DCE               
$11BD  AD CE 3D  LDA $3DCE               
$11C0  C9 1F     CMP #$1F                
$11C2  90 03     BCC L_11C7              
$11C4  4C CD 11  JMP L_11CD              

L_11C7:
$11C7  20 C0 0A  JSR L_0AC0              
$11CA  4C 87 11  JMP L_1187              

L_11CD:
; Called/jumped from: $11C4
$11CD  20 9D 0A  JSR L_0A9D              
$11D0  A2 8A     LDX #$8A                
$11D2  A0 38     LDY #$38                
$11D4  20 F2 12  JSR L_12F2              
$11D7  A9 07     LDA #$07                
$11D9  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$11DC  A9 08     LDA #$08                
$11DE  8D CE 3D  STA $3DCE               

L_11E1:
; Called/jumped from: $1229
$11E1  20 2C 13  JSR L_132C              
$11E4  20 9B 21  JSR L_219B              
$11E7  AD D1 3D  LDA $3DD1               
$11EA  D0 03     BNE L_11EF              
$11EC  4C F7 11  JMP L_11F7              

L_11EF:
$11EF  AD D0 3D  LDA $3DD0               
$11F2  F0 03     BEQ L_11F7              
$11F4  4C 19 12  JMP L_1219              

L_11F7:
; Called/jumped from: $11EC
$11F7  20 6F 1D  JSR L_1D6F              
$11FA  AD D1 3D  LDA $3DD1               
$11FD  D0 03     BNE L_1202              
$11FF  4C 19 12  JMP L_1219              

L_1202:
$1202  20 C1 1E  JSR L_1EC1              
$1205  AD D1 3D  LDA $3DD1               
$1208  F0 03     BEQ L_120D              
$120A  4C 13 12  JMP L_1213              

L_120D:
$120D  20 AB 13  JSR L_13AB              
$1210  4C 19 12  JMP L_1219              

L_1213:
; Called/jumped from: $120A
$1213  20 8B 13  JSR L_138B              
$1216  20 E2 13  JSR L_13E2              

L_1219:
; Called/jumped from: $11F4, $11FF, $1210
$1219  EE CE 3D  INC $3DCE               
$121C  AD CE 3D  LDA $3DCE               
$121F  C9 1F     CMP #$1F                
$1221  90 03     BCC L_1226              
$1223  4C 2C 12  JMP L_122C              

L_1226:
$1226  20 C0 0A  JSR L_0AC0              
$1229  4C E1 11  JMP L_11E1              

L_122C:
; Called/jumped from: $1223
$122C  A9 06     LDA #$06                
$122E  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$1231  A2 06     LDX #$06                
$1233  A0 01     LDY #$01                
$1235  20 73 08  JSR SET_CURSOR          
$1238  A2 4D     LDX #$4D                
$123A  A0 38     LDY #$38                
$123C  20 91 08  JSR PRINT_ZSTRING_XY    
$123F  A9 07     LDA #$07                
$1241  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$1244  20 4A 40  JSR L_404A              
$1247  EA        NOP                     
$1248  EA        NOP                     
$1249  EA        NOP                     
$124A  EA        NOP                     
$124B  EA        NOP                     
$124C  EA        NOP                     
$124D  EA        NOP                     
$124E  EA        NOP                     
$124F  EA        NOP                     
$1250  EA        NOP                     
$1251  EA        NOP                     
$1252  EA        NOP                     
$1253  AD D9 3D  LDA $3DD9               
$1256  18        CLC                     
$1257  69 01     ADC #$01                
$1259  AA        TAX                     
$125A  A0 00     LDY #$00                
$125C  20 73 08  JSR SET_CURSOR          
$125F  A2 99     LDX #$99                
$1261  A0 39     LDY #$39                
$1263  20 91 08  JSR PRINT_ZSTRING_XY    
$1266  AD D2 3D  LDA $3DD2               
$1269  20 A8 17  JSR L_17A8              
$126C  AD D9 3D  LDA $3DD9               
$126F  18        CLC                     
$1270  69 02     ADC #$02                
$1272  AA        TAX                     
$1273  A0 00     LDY #$00                
$1275  20 73 08  JSR SET_CURSOR          
$1278  A2 B2     LDX #$B2                
$127A  A0 39     LDY #$39                
$127C  20 91 08  JSR PRINT_ZSTRING_XY    
$127F  AD D3 3D  LDA $3DD3               
$1282  20 A8 17  JSR L_17A8              
$1285  AD D9 3D  LDA $3DD9               
$1288  18        CLC                     
$1289  69 03     ADC #$03                
$128B  AA        TAX                     
$128C  A0 00     LDY #$00                
$128E  20 73 08  JSR SET_CURSOR          
$1291  A2 CD     LDX #$CD                
$1293  A0 39     LDY #$39                
$1295  20 91 08  JSR PRINT_ZSTRING_XY    
$1298  AD D4 3D  LDA $3DD4               
$129B  20 A8 17  JSR L_17A8              
$129E  AD D9 3D  LDA $3DD9               
$12A1  18        CLC                     
$12A2  69 04     ADC #$04                
$12A4  AA        TAX                     
$12A5  A0 00     LDY #$00                
$12A7  20 73 08  JSR SET_CURSOR          
$12AA  A2 EC     LDX #$EC                
$12AC  A0 39     LDY #$39                
$12AE  20 91 08  JSR PRINT_ZSTRING_XY    
$12B1  AD D5 3D  LDA $3DD5               
$12B4  20 A8 17  JSR L_17A8              
$12B7  AD D9 3D  LDA $3DD9               
$12BA  18        CLC                     
$12BB  69 06     ADC #$06                
$12BD  AA        TAX                     
$12BE  A0 00     LDY #$00                
$12C0  20 73 08  JSR SET_CURSOR          
$12C3  A2 0B     LDX #$0B                
$12C5  A0 3A     LDY #$3A                
$12C7  20 91 08  JSR PRINT_ZSTRING_XY    
$12CA  AD D6 3D  LDA $3DD6               
$12CD  20 A8 17  JSR L_17A8              
$12D0  AD D6 3D  LDA $3DD6               
$12D3  F0 03     BEQ L_12D8              
$12D5  4C EB 12  JMP L_12EB              

L_12D8:
$12D8  AD D9 3D  LDA $3DD9               
$12DB  18        CLC                     
$12DC  69 07     ADC #$07                
$12DE  AA        TAX                     
$12DF  A0 01     LDY #$01                
$12E1  20 73 08  JSR SET_CURSOR          
$12E4  A2 20     LDX #$20                
$12E6  A0 3A     LDY #$3A                
$12E8  20 91 08  JSR PRINT_ZSTRING_XY    

L_12EB:
; Called/jumped from: $12D5
$12EB  20 47 09  JSR L_0947              
$12EE  20 E3 0A  JSR L_0AE3              
$12F1  60        RTS                     

L_12F2:
; Called/jumped from: $1137, $115B, $117F, $11D4
$12F2  86 FB     STX $FB                 
$12F4  84 FC     STY $FC                 
$12F6  A0 00     LDY #$00                

L_12F8:
; Called/jumped from: $1307
$12F8  A9 20     LDA #$20                
$12FA  99 FB 04  STA $04FB,Y             
$12FD  A9 01     LDA #$01                
$12FF  99 FB D8  STA $D8FB,Y             
$1302  C8        INY                     
$1303  C0 14     CPY #$14                
$1305  B0 03     BCS L_130A              
$1307  4C F8 12  JMP L_12F8              

L_130A:
$130A  A0 00     LDY #$00                

L_130C:
; Called/jumped from: $1328
$130C  C0 14     CPY #$14                
$130E  D0 03     BNE L_1313              
$1310  4C 2B 13  JMP L_132B              

L_1313:
$1313  B1 FB     LDA ($FB),Y             
$1315  D0 03     BNE L_131A              
$1317  4C 2B 13  JMP L_132B              

L_131A:
$131A  20 7A 0A  JSR L_0A7A              
$131D  99 FB 04  STA $04FB,Y             
$1320  A9 01     LDA #$01                
$1322  99 FB D8  STA $D8FB,Y             
$1325  C8        INY                     
$1326  F0 03     BEQ L_132B              
$1328  4C 0C 13  JMP L_130C              

L_132B:
; Called/jumped from: $1310, $1317
$132B  60        RTS                     

L_132C:
; Called/jumped from: $1187, $11E1
$132C  AD CE 3D  LDA $3DCE               
$132F  38        SEC                     
$1330  E9 08     SBC #$08                
$1332  AA        TAX                     
$1333  A9 2E     LDA #$2E                
$1335  9D 19 05  STA $0519,X             
$1338  A9 01     LDA #$01                
$133A  9D 19 D9  STA $D919,X             
$133D  60        RTS                     

L_133E:
; Called/jumped from: $112D, $1151, $1175
$133E  86 FB     STX $FB                 
$1340  84 FC     STY $FC                 

L_1342:
$1342  AE D9 3D  LDX $3DD9               
$1345  A0 01     LDY #$01                
$1347  20 73 08  JSR SET_CURSOR          
$134A  20 78 08  JSR L_0878              
$134D  EE D9 3D  INC $3DD9               
$1350  60        RTS                     

L_1351:
; Called/jumped from: $137D, $136F
$1351  AE D9 3D  LDX $3DD9               
$1354  A0 01     LDY #$01                
$1356  20 73 08  JSR SET_CURSOR          
$1359  A2 5A     LDX #$5A                
$135B  A0 39     LDY #$39                
$135D  20 91 08  JSR PRINT_ZSTRING_XY    
$1360  AD CE 3D  LDA $3DCE               
$1363  20 A8 17  JSR L_17A8              
$1366  A9 20     LDA #$20                
$1368  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$136B  20 DB 17  JSR L_17DB              
$136E  60        RTS                     

L_136F:
; Called/jumped from: $11B1
$136F  20 51 13  JSR L_1351              
$1372  A2 80     LDX #$80                
$1374  A0 39     LDY #$39                
$1376  20 91 08  JSR PRINT_ZSTRING_XY    
$1379  EE D9 3D  INC $3DD9               
$137C  60        RTS                     

L_137D:
; Called/jumped from: $11AB
$137D  20 51 13  JSR L_1351              
$1380  A2 8F     LDX #$8F                
$1382  A0 39     LDY #$39                
$1384  20 91 08  JSR PRINT_ZSTRING_XY    
$1387  EE D9 3D  INC $3DD9               
$138A  60        RTS                     

L_138B:
; Called/jumped from: $1213
$138B  AE D9 3D  LDX $3DD9               
$138E  A0 01     LDY #$01                
$1390  20 73 08  JSR SET_CURSOR          
$1393  A2 5A     LDX #$5A                
$1395  A0 39     LDY #$39                
$1397  20 91 08  JSR PRINT_ZSTRING_XY    
$139A  AD CE 3D  LDA $3DCE               
$139D  20 A8 17  JSR L_17A8              
$13A0  A2 E5     LDX #$E5                
$13A2  A0 38     LDY #$38                
$13A4  20 91 08  JSR PRINT_ZSTRING_XY    
$13A7  EE D9 3D  INC $3DD9               
$13AA  60        RTS                     

L_13AB:
; Called/jumped from: $120D
$13AB  AE D9 3D  LDX $3DD9               
$13AE  A0 01     LDY #$01                
$13B0  20 73 08  JSR SET_CURSOR          
$13B3  A2 5A     LDX #$5A                
$13B5  A0 39     LDY #$39                
$13B7  20 91 08  JSR PRINT_ZSTRING_XY    
$13BA  AD CE 3D  LDA $3DCE               
$13BD  20 A8 17  JSR L_17A8              
$13C0  A2 00     LDX #$00                
$13C2  A0 39     LDY #$39                
$13C4  20 91 08  JSR PRINT_ZSTRING_XY    
$13C7  EE D9 3D  INC $3DD9               
$13CA  60        RTS                     

L_13CB:
; Called/jumped from: $1126
$13CB  AE D6 3D  LDX $3DD6               
$13CE  A9 03     LDA #$03                
$13D0  9D B5 3F  STA $3FB5,X             
$13D3  A9 00     LDA #$00                
$13D5  9D CF 3F  STA $3FCF,X             
$13D8  9D E9 3F  STA $3FE9,X             
$13DB  EE D6 3D  INC $3DD6               
$13DE  EE D4 3D  INC $3DD4               
$13E1  60        RTS                     

L_13E2:
; Called/jumped from: $1216
$13E2  AE D6 3D  LDX $3DD6               
$13E5  A9 04     LDA #$04                
$13E7  9D B5 3F  STA $3FB5,X             
$13EA  AD CE 3D  LDA $3DCE               
$13ED  9D CF 3F  STA $3FCF,X             
$13F0  A9 00     LDA #$00                
$13F2  9D E9 3F  STA $3FE9,X             
$13F5  EE D6 3D  INC $3DD6               
$13F8  EE D5 3D  INC $3DD5               
$13FB  60        RTS                     

L_13FC:
; Called/jumped from: $114A, $116E
$13FC  AE D6 3D  LDX $3DD6               
$13FF  A9 02     LDA #$02                
$1401  9D B5 3F  STA $3FB5,X             
$1404  AD CF 3D  LDA $3DCF               
$1407  9D CF 3F  STA $3FCF,X             
$140A  A9 00     LDA #$00                
$140C  9D E9 3F  STA $3FE9,X             
$140F  EE D6 3D  INC $3DD6               
$1412  EE D3 3D  INC $3DD3               
$1415  60        RTS                     

L_1416:
; Called/jumped from: $11B4
$1416  AE D6 3D  LDX $3DD6               
$1419  A9 01     LDA #$01                
$141B  9D B5 3F  STA $3FB5,X             
$141E  AD CE 3D  LDA $3DCE               
$1421  9D CF 3F  STA $3FCF,X             
$1424  AD D0 3D  LDA $3DD0               
$1427  9D E9 3F  STA $3FE9,X             
$142A  8E D7 3D  STX $3DD7               
$142D  EE D6 3D  INC $3DD6               
$1430  60        RTS                     

L_1431:
; Called/jumped from: $0FF7
$1431  A2 52     LDX #$52                
$1433  A0 37     LDY #$37                
$1435  A9 14     LDA #$14                
$1437  20 ED 08  JSR L_08ED              
$143A  AD D6 3D  LDA $3DD6               
$143D  F0 03     BEQ L_1442              
$143F  4C 54 14  JMP L_1454              

L_1442:
$1442  A2 05     LDX #$05                
$1444  A0 01     LDY #$01                
$1446  20 73 08  JSR SET_CURSOR          
$1449  A2 40     LDX #$40                
$144B  A0 3A     LDY #$3A                
$144D  20 91 08  JSR PRINT_ZSTRING_XY    
$1450  20 E3 0A  JSR L_0AE3              
$1453  60        RTS                     

L_1454:
; Called/jumped from: $143F
$1454  A2 05     LDX #$05                
$1456  A0 01     LDY #$01                
$1458  20 73 08  JSR SET_CURSOR          
$145B  A2 60     LDX #$60                
$145D  A0 3A     LDY #$3A                
$145F  20 91 08  JSR PRINT_ZSTRING_XY    
$1462  A9 07     LDA #$07                
$1464  8D DA 3D  STA $3DDA               
$1467  A9 00     LDA #$00                
$1469  8D D7 3D  STA $3DD7               

L_146C:
; Called/jumped from: $1524
$146C  AD DA 3D  LDA $3DDA               
$146F  C9 14     CMP #$14                
$1471  B0 03     BCS L_1476              
$1473  4C 95 14  JMP L_1495              

L_1476:
$1476  20 E3 0A  JSR L_0AE3              
$1479  A2 52     LDX #$52                
$147B  A0 37     LDY #$37                
$147D  A9 14     LDA #$14                
$147F  20 ED 08  JSR L_08ED              
$1482  A2 05     LDX #$05                
$1484  A0 01     LDY #$01                
$1486  20 73 08  JSR SET_CURSOR          
$1489  A2 75     LDX #$75                
$148B  A0 3A     LDY #$3A                
$148D  20 91 08  JSR PRINT_ZSTRING_XY    
$1490  A9 07     LDA #$07                
$1492  8D DA 3D  STA $3DDA               

L_1495:
; Called/jumped from: $1473
$1495  AE D7 3D  LDX $3DD7               
$1498  20 B7 19  JSR L_19B7              

L_149B:
$149B  AE DA 3D  LDX $3DDA               
$149E  A0 01     LDY #$01                
$14A0  20 73 08  JSR SET_CURSOR          
$14A3  AD D7 3D  LDA $3DD7               
$14A6  18        CLC                     
$14A7  69 01     ADC #$01                
$14A9  20 A8 17  JSR L_17A8              
$14AC  A9 2E     LDA #$2E                
$14AE  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$14B1  A9 20     LDA #$20                
$14B3  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$14B6  AE D7 3D  LDX $3DD7               
$14B9  20 01 18  JSR L_1801              
$14BC  EE DA 3D  INC $3DDA               
$14BF  AE D7 3D  LDX $3DD7               
$14C2  BD B5 3F  LDA $3FB5,X             
$14C5  C9 01     CMP #$01                
$14C7  F0 03     BEQ L_14CC              
$14C9  4C E4 14  JMP L_14E4              

L_14CC:
$14CC  AE DA 3D  LDX $3DDA               
$14CF  A0 03     LDY #$03                
$14D1  20 73 08  JSR SET_CURSOR          
$14D4  A2 96     LDX #$96                
$14D6  A0 3A     LDY #$3A                
$14D8  20 91 08  JSR PRINT_ZSTRING_XY    
$14DB  AE D7 3D  LDX $3DD7               
$14DE  20 95 19  JSR L_1995              
$14E1  EE DA 3D  INC $3DDA               

L_14E4:
; Called/jumped from: $14C9
$14E4  AD D1 3D  LDA $3DD1               
$14E7  F0 03     BEQ L_14EC              
$14E9  4C FE 14  JMP L_14FE              

L_14EC:
$14EC  AE DA 3D  LDX $3DDA               
$14EF  A0 03     LDY #$03                
$14F1  20 73 08  JSR SET_CURSOR          
$14F4  A2 9C     LDX #$9C                
$14F6  A0 3A     LDY #$3A                
$14F8  20 91 08  JSR PRINT_ZSTRING_XY    
$14FB  4C 10 15  JMP L_1510              

L_14FE:
; Called/jumped from: $14E9
$14FE  20 72 0B  JSR L_0B72              
$1501  AE DA 3D  LDX $3DDA               
$1504  A0 03     LDY #$03                
$1506  20 73 08  JSR SET_CURSOR          
$1509  A2 F7     LDX #$F7                
$150B  A0 3C     LDY #$3C                
$150D  20 91 08  JSR PRINT_ZSTRING_XY    

L_1510:
; Called/jumped from: $14FB
$1510  EE DA 3D  INC $3DDA               
$1513  EE DA 3D  INC $3DDA               
$1516  EE D7 3D  INC $3DD7               
$1519  AD D7 3D  LDA $3DD7               
$151C  CD D6 3D  CMP $3DD6               
$151F  90 03     BCC L_1524              
$1521  4C 27 15  JMP L_1527              

L_1524:
$1524  4C 6C 14  JMP L_146C              

L_1527:
; Called/jumped from: $1521
$1527  20 E3 0A  JSR L_0AE3              
$152A  60        RTS                     

L_152B:
; Called/jumped from: $1003
$152B  A2 79     LDX #$79                
$152D  A0 37     LDY #$37                
$152F  A9 14     LDA #$14                
$1531  20 ED 08  JSR L_08ED              
$1534  AD D6 3D  LDA $3DD6               
$1537  F0 03     BEQ L_153C              
$1539  4C 4E 15  JMP L_154E              

L_153C:
$153C  A2 05     LDX #$05                
$153E  A0 01     LDY #$01                
$1540  20 73 08  JSR SET_CURSOR          
$1543  A2 40     LDX #$40                
$1545  A0 3A     LDY #$3A                
$1547  20 91 08  JSR PRINT_ZSTRING_XY    
$154A  20 E3 0A  JSR L_0AE3              
$154D  60        RTS                     

L_154E:
; Called/jumped from: $1539
$154E  A9 01     LDA #$01                
$1550  8D 33 3D  STA $3D33               
$1553  20 44 0B  JSR L_0B44              
$1556  A2 05     LDX #$05                
$1558  A0 01     LDY #$01                
$155A  20 73 08  JSR SET_CURSOR          
$155D  A2 B1     LDX #$B1                
$155F  A0 3A     LDY #$3A                
$1561  20 91 08  JSR PRINT_ZSTRING_XY    
$1564  A2 06     LDX #$06                
$1566  A0 01     LDY #$01                
$1568  20 73 08  JSR SET_CURSOR          
$156B  A2 F7     LDX #$F7                
$156D  A0 3C     LDY #$3C                
$156F  20 91 08  JSR PRINT_ZSTRING_XY    
$1572  A9 08     LDA #$08                
$1574  8D DA 3D  STA $3DDA               
$1577  A9 00     LDA #$00                
$1579  8D D7 3D  STA $3DD7               

L_157C:
; Called/jumped from: $160B
$157C  AD DA 3D  LDA $3DDA               
$157F  C9 15     CMP #$15                
$1581  B0 03     BCS L_1586              
$1583  4C B6 15  JMP L_15B6              

L_1586:
$1586  20 E3 0A  JSR L_0AE3              
$1589  A2 79     LDX #$79                
$158B  A0 37     LDY #$37                
$158D  A9 14     LDA #$14                
$158F  20 ED 08  JSR L_08ED              
$1592  20 44 0B  JSR L_0B44              
$1595  A2 05     LDX #$05                
$1597  A0 01     LDY #$01                
$1599  20 73 08  JSR SET_CURSOR          
$159C  A2 B1     LDX #$B1                
$159E  A0 3A     LDY #$3A                
$15A0  20 91 08  JSR PRINT_ZSTRING_XY    
$15A3  A2 06     LDX #$06                
$15A5  A0 01     LDY #$01                
$15A7  20 73 08  JSR SET_CURSOR          
$15AA  A2 F7     LDX #$F7                
$15AC  A0 3C     LDY #$3C                
$15AE  20 91 08  JSR PRINT_ZSTRING_XY    
$15B1  A9 08     LDA #$08                
$15B3  8D DA 3D  STA $3DDA               

L_15B6:
; Called/jumped from: $1583
$15B6  AE DA 3D  LDX $3DDA               
$15B9  A0 01     LDY #$01                
$15BB  20 73 08  JSR SET_CURSOR          
$15BE  AE D7 3D  LDX $3DD7               
$15C1  20 01 18  JSR L_1801              
$15C4  EE DA 3D  INC $3DDA               
$15C7  AE DA 3D  LDX $3DDA               
$15CA  A0 02     LDY #$02                
$15CC  20 73 08  JSR SET_CURSOR          
$15CF  A2 F7     LDX #$F7                
$15D1  A0 3C     LDY #$3C                
$15D3  20 91 08  JSR PRINT_ZSTRING_XY    
$15D6  A9 20     LDA #$20                
$15D8  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$15DB  AE D7 3D  LDX $3DD7               
$15DE  20 F6 19  JSR L_19F6              
$15E1  AD D1 3D  LDA $3DD1               
$15E4  D0 03     BNE L_15E9              
$15E6  4C F3 15  JMP L_15F3              

L_15E9:
$15E9  A2 C0     LDX #$C0                
$15EB  A0 3A     LDY #$3A                
$15ED  20 91 08  JSR PRINT_ZSTRING_XY    
$15F0  4C FA 15  JMP L_15FA              

L_15F3:
; Called/jumped from: $15E6
$15F3  A2 C3     LDX #$C3                
$15F5  A0 3A     LDY #$3A                
$15F7  20 91 08  JSR PRINT_ZSTRING_XY    

L_15FA:
; Called/jumped from: $15F0
$15FA  EE DA 3D  INC $3DDA               
$15FD  EE DA 3D  INC $3DDA               
$1600  EE D7 3D  INC $3DD7               
$1603  AD D7 3D  LDA $3DD7               
$1606  CD D6 3D  CMP $3DD6               
$1609  B0 03     BCS L_160E              
$160B  4C 7C 15  JMP L_157C              

L_160E:
$160E  A2 CA     LDX #$CA                
$1610  A0 3A     LDY #$3A                
$1612  A9 11     LDA #$11                
$1614  86 FB     STX $FB                 
$1616  84 FC     STY $FC                 
$1618  8D E2 3C  STA $3CE2               
$161B  A2 15     LDX #$15                
$161D  20 D9 08  JSR PRINT_CENTERED      
$1620  20 E3 0A  JSR L_0AE3              
$1623  60        RTS                     

L_1624:
; Called/jumped from: $1009
$1624  A2 8E     LDX #$8E                
$1626  A0 37     LDY #$37                
$1628  A9 10     LDA #$10                
$162A  20 ED 08  JSR L_08ED              
$162D  AD D6 3D  LDA $3DD6               
$1630  F0 03     BEQ L_1635              
$1632  4C 47 16  JMP L_1647              

L_1635:
$1635  A2 05     LDX #$05                
$1637  A0 01     LDY #$01                
$1639  20 73 08  JSR SET_CURSOR          
$163C  A2 40     LDX #$40                
$163E  A0 3A     LDY #$3A                
$1640  20 91 08  JSR PRINT_ZSTRING_XY    
$1643  20 E3 0A  JSR L_0AE3              
$1646  60        RTS                     

L_1647:
; Called/jumped from: $1632
$1647  A9 00     LDA #$00                
$1649  8D D7 3D  STA $3DD7               

L_164C:
; Called/jumped from: $1689
$164C  A9 05     LDA #$05                
$164E  8D DA 3D  STA $3DDA               

L_1651:
; Called/jumped from: $167A
$1651  AE DA 3D  LDX $3DDA               
$1654  A0 02     LDY #$02                
$1656  20 73 08  JSR SET_CURSOR          
$1659  20 6E 18  JSR L_186E              
$165C  AE D7 3D  LDX $3DD7               
$165F  20 94 18  JSR L_1894              
$1662  EE DA 3D  INC $3DDA               
$1665  EE D7 3D  INC $3DD7               
$1668  AD D7 3D  LDA $3DD7               
$166B  CD D6 3D  CMP $3DD6               
$166E  90 03     BCC L_1673              
$1670  4C 8C 16  JMP L_168C              

L_1673:
$1673  AD DA 3D  LDA $3DDA               
$1676  C9 15     CMP #$15                
$1678  B0 03     BCS L_167D              
$167A  4C 51 16  JMP L_1651              

L_167D:
$167D  20 E3 0A  JSR L_0AE3              
$1680  A2 8E     LDX #$8E                
$1682  A0 37     LDY #$37                
$1684  A9 10     LDA #$10                
$1686  20 ED 08  JSR L_08ED              
$1689  4C 4C 16  JMP L_164C              

L_168C:
; Called/jumped from: $1670
$168C  A9 18     LDA #$18                
$168E  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$1691  A2 18     LDX #$18                
$1693  A0 01     LDY #$01                
$1695  20 73 08  JSR SET_CURSOR          
$1698  A2 5B     LDX #$5B                
$169A  A0 53     LDY #$53                
$169C  20 91 08  JSR PRINT_ZSTRING_XY    

L_169F:
; Called/jumped from: $16E5
$169F  A9 15     LDA #$15                
$16A1  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$16A4  A2 15     LDX #$15                
$16A6  A0 0D     LDY #$0D                
$16A8  20 73 08  JSR SET_CURSOR          
$16AB  A2 10     LDX #$10                
$16AD  A0 3B     LDY #$3B                
$16AF  20 91 08  JSR PRINT_ZSTRING_XY    
$16B2  20 43 17  JSR L_1743              
$16B5  AD 0C 40  LDA $400C               
$16B8  D0 03     BNE L_16BD              
$16BA  4C D2 16  JMP L_16D2              

L_16BD:
$16BD  AD 0A 40  LDA $400A               
$16C0  D0 03     BNE L_16C5              
$16C2  4C 42 17  JMP L_1742              

L_16C5:
$16C5  CD D6 3D  CMP $3DD6               
$16C8  B0 03     BCS L_16CD              
$16CA  4C E8 16  JMP L_16E8              

L_16CD:
$16CD  D0 03     BNE L_16D2              
$16CF  4C E8 16  JMP L_16E8              

L_16D2:
; Called/jumped from: $16BA
$16D2  A9 16     LDA #$16                
$16D4  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$16D7  A2 16     LDX #$16                
$16D9  A0 0B     LDY #$0B                
$16DB  20 73 08  JSR SET_CURSOR          
$16DE  A2 4A     LDX #$4A                
$16E0  A0 3B     LDY #$3B                
$16E2  20 91 08  JSR PRINT_ZSTRING_XY    
$16E5  4C 9F 16  JMP L_169F              

L_16E8:
; Called/jumped from: $16CA, $16CF
$16E8  38        SEC                     
$16E9  E9 01     SBC #$01                
$16EB  8D D7 3D  STA $3DD7               
$16EE  A9 15     LDA #$15                
$16F0  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$16F3  A9 16     LDA #$16                
$16F5  20 14 0A  JSR DELAY_OR_SCREEN_HELPER

L_16F8:
$16F8  A9 14     LDA #$14                
$16FA  AE D7 3D  LDX $3DD7               
$16FD  20 05 19  JSR L_1905              
$1700  AE D7 3D  LDX $3DD7               
$1703  20 F6 19  JSR L_19F6              
$1706  A2 16     LDX #$16                
$1708  A0 00     LDY #$00                
$170A  20 73 08  JSR SET_CURSOR          
$170D  AD D1 3D  LDA $3DD1               
$1710  D0 03     BNE L_1715              
$1712  4C 2A 17  JMP L_172A              

L_1715:
$1715  A2 67     LDX #$67                
$1717  A0 3B     LDY #$3B                
$1719  A9 0D     LDA #$0D                
$171B  86 FB     STX $FB                 
$171D  84 FC     STY $FC                 
$171F  8D E2 3C  STA $3CE2               
$1722  A2 15     LDX #$15                
$1724  20 D9 08  JSR PRINT_CENTERED      
$1727  4C 3C 17  JMP L_173C              

L_172A:
; Called/jumped from: $1712
$172A  A2 75     LDX #$75                
$172C  A0 3B     LDY #$3B                
$172E  A9 11     LDA #$11                
$1730  86 FB     STX $FB                 
$1732  84 FC     STY $FC                 
$1734  8D E2 3C  STA $3CE2               
$1737  A2 15     LDX #$15                
$1739  20 D9 08  JSR PRINT_CENTERED      

L_173C:
; Called/jumped from: $1727
$173C  20 47 09  JSR L_0947              
$173F  20 E3 0A  JSR L_0AE3              

L_1742:
; Called/jumped from: $16C2
$1742  60        RTS                     

L_1743:
; Called/jumped from: $16B2
$1743  A9 00     LDA #$00                
$1745  8D 0A 40  STA $400A               
$1748  8D 0B 40  STA $400B               
$174B  8D 0C 40  STA $400C               

L_174E:
; Called/jumped from: $1753, $1761, $1768, $1772, $1797
$174E  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$1751  D0 03     BNE L_1756              
$1753  4C 4E 17  JMP L_174E              

L_1756:
$1756  C9 0D     CMP #$0D                
$1758  D0 03     BNE L_175D              
$175A  4C 9A 17  JMP L_179A              

L_175D:
$175D  C9 30     CMP #$30                
$175F  B0 03     BCS L_1764              
$1761  4C 4E 17  JMP L_174E              

L_1764:
$1764  C9 3A     CMP #$3A                
$1766  90 03     BCC L_176B              
$1768  4C 4E 17  JMP L_174E              

L_176B:
$176B  AE 0B 40  LDX $400B               
$176E  E0 02     CPX #$02                
$1770  90 03     BCC L_1775              
$1772  4C 4E 17  JMP L_174E              

L_1775:
$1775  48        PHA                     
$1776  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$1779  68        PLA                     
$177A  38        SEC                     
$177B  E9 30     SBC #$30                
$177D  8D 0D 40  STA $400D               
$1780  AD 0A 40  LDA $400A               
$1783  0A        ASL A                   
$1784  8D 0E 40  STA $400E               
$1787  0A        ASL A                   
$1788  0A        ASL A                   
$1789  18        CLC                     
$178A  6D 0E 40  ADC $400E               
$178D  18        CLC                     
$178E  6D 0D 40  ADC $400D               
$1791  8D 0A 40  STA $400A               
$1794  EE 0B 40  INC $400B               
$1797  4C 4E 17  JMP L_174E              

L_179A:
; Called/jumped from: $175A
$179A  AD 0B 40  LDA $400B               
$179D  D0 03     BNE L_17A2              
$179F  4C A7 17  JMP L_17A7              

L_17A2:
$17A2  A9 01     LDA #$01                
$17A4  8D 0C 40  STA $400C               

L_17A7:
; Called/jumped from: $179F
$17A7  60        RTS                     

L_17A8:
; Called/jumped from: $14A9, $1849, $1832, $18DD, $18BC, $18FB, $1363, $1269, $1282, $129B, $12B4, $12CD, $1886, $13BD, $139D
$17A8  8D 0E 40  STA $400E               
$17AB  A2 00     LDX #$00                

L_17AD:
; Called/jumped from: $17C0
$17AD  AD 0E 40  LDA $400E               
$17B0  C9 0A     CMP #$0A                
$17B2  B0 03     BCS L_17B7              
$17B4  4C C3 17  JMP L_17C3              

L_17B7:
$17B7  38        SEC                     
$17B8  E9 0A     SBC #$0A                
$17BA  8D 0E 40  STA $400E               
$17BD  E8        INX                     
$17BE  F0 03     BEQ L_17C3              
$17C0  4C AD 17  JMP L_17AD              

L_17C3:
; Called/jumped from: $17B4
$17C3  E0 00     CPX #$00                
$17C5  D0 03     BNE L_17CA              
$17C7  4C D1 17  JMP L_17D1              

L_17CA:
$17CA  8A        TXA                     
$17CB  18        CLC                     
$17CC  69 30     ADC #$30                
$17CE  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT

L_17D1:
; Called/jumped from: $17C7
$17D1  AD 0E 40  LDA $400E               
$17D4  18        CLC                     
$17D5  69 30     ADC #$30                
$17D7  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$17DA  60        RTS                     

L_17DB:
; Called/jumped from: $1822, $18CD, $136B
$17DB  AD D0 3D  LDA $3DD0               
$17DE  C9 01     CMP #$01                
$17E0  D0 03     BNE L_17E5              
$17E2  4C F3 17  JMP L_17F3              

L_17E5:
$17E5  C9 02     CMP #$02                
$17E7  D0 03     BNE L_17EC              
$17E9  4C FA 17  JMP L_17FA              

L_17EC:
$17EC  A2 74     LDX #$74                
$17EE  A0 39     LDY #$39                
$17F0  4C 91 08  JMP PRINT_ZSTRING_XY    

L_17F3:
; Called/jumped from: $17E2
$17F3  A2 5F     LDX #$5F                
$17F5  A0 39     LDY #$39                
$17F7  4C 91 08  JMP PRINT_ZSTRING_XY    

L_17FA:
; Called/jumped from: $17E9
$17FA  A2 66     LDX #$66                
$17FC  A0 39     LDY #$39                
$17FE  4C 91 08  JMP PRINT_ZSTRING_XY    

L_1801:
; Called/jumped from: $14B9, $15C1
$1801  8E D8 3D  STX $3DD8               
$1804  BD B5 3F  LDA $3FB5,X             
$1807  C9 04     CMP #$04                
$1809  D0 03     BNE L_180E              
$180B  4C 35 18  JMP L_1835              

L_180E:
$180E  C9 03     CMP #$03                
$1810  D0 03     BNE L_1815              
$1812  4C 4C 18  JMP L_184C              

L_1815:
$1815  C9 02     CMP #$02                
$1817  D0 03     BNE L_181C              
$1819  4C 53 18  JMP L_1853              

L_181C:
$181C  BD E9 3F  LDA $3FE9,X             
$181F  8D D0 3D  STA $3DD0               
$1822  20 DB 17  JSR L_17DB              
$1825  A2 AE     LDX #$AE                
$1827  A0 3A     LDY #$3A                
$1829  20 91 08  JSR PRINT_ZSTRING_XY    
$182C  AE D8 3D  LDX $3DD8               
$182F  BD CF 3F  LDA $3FCF,X             
$1832  4C A8 17  JMP L_17A8              

L_1835:
; Called/jumped from: $180B
$1835  A2 C4     LDX #$C4                
$1837  A0 38     LDY #$38                
$1839  20 91 08  JSR PRINT_ZSTRING_XY    
$183C  A2 AE     LDX #$AE                
$183E  A0 3A     LDY #$3A                
$1840  20 91 08  JSR PRINT_ZSTRING_XY    
$1843  AE D8 3D  LDX $3DD8               
$1846  BD CF 3F  LDA $3FCF,X             
$1849  4C A8 17  JMP L_17A8              

L_184C:
; Called/jumped from: $1812
$184C  A2 B4     LDX #$B4                
$184E  A0 38     LDY #$38                
$1850  4C 91 08  JMP PRINT_ZSTRING_XY    

L_1853:
; Called/jumped from: $1819
$1853  AE D8 3D  LDX $3DD8               
$1856  BD CF 3F  LDA $3FCF,X             
$1859  C9 01     CMP #$01                
$185B  D0 03     BNE L_1860              
$185D  4C 67 18  JMP L_1867              

L_1860:
$1860  A2 38     LDX #$38                
$1862  A0 39     LDY #$39                
$1864  4C 91 08  JMP PRINT_ZSTRING_XY    

L_1867:
; Called/jumped from: $185D
$1867  A2 16     LDX #$16                
$1869  A0 39     LDY #$39                
$186B  4C 91 08  JMP PRINT_ZSTRING_XY    

L_186E:
; Called/jumped from: $1659
$186E  AD D7 3D  LDA $3DD7               
$1871  18        CLC                     
$1872  69 01     ADC #$01                
$1874  8D 0E 40  STA $400E               
$1877  C9 0A     CMP #$0A                
$1879  90 03     BCC L_187E              
$187B  4C 83 18  JMP L_1883              

L_187E:
$187E  A9 20     LDA #$20                
$1880  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT

L_1883:
; Called/jumped from: $187B
$1883  AD 0E 40  LDA $400E               
$1886  20 A8 17  JSR L_17A8              
$1889  A9 2E     LDA #$2E                
$188B  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$188E  A9 20     LDA #$20                
$1890  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$1893  60        RTS                     

L_1894:
; Called/jumped from: $1992, $165F
$1894  8E D8 3D  STX $3DD8               
$1897  BD B5 3F  LDA $3FB5,X             
$189A  C9 04     CMP #$04                
$189C  D0 03     BNE L_18A1              
$189E  4C D0 18  JMP L_18D0              

L_18A1:
$18A1  C9 03     CMP #$03                
$18A3  D0 03     BNE L_18A8              
$18A5  4C E7 18  JMP L_18E7              

L_18A8:
$18A8  C9 02     CMP #$02                
$18AA  D0 03     BNE L_18AF              
$18AC  4C EE 18  JMP L_18EE              

L_18AF:
$18AF  A2 5A     LDX #$5A                
$18B1  A0 39     LDY #$39                
$18B3  20 91 08  JSR PRINT_ZSTRING_XY    
$18B6  AE D8 3D  LDX $3DD8               
$18B9  BD CF 3F  LDA $3FCF,X             
$18BC  20 A8 17  JSR L_17A8              
$18BF  A9 20     LDA #$20                
$18C1  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$18C4  AE D8 3D  LDX $3DD8               
$18C7  BD E9 3F  LDA $3FE9,X             
$18CA  8D D0 3D  STA $3DD0               
$18CD  4C DB 17  JMP L_17DB              

L_18D0:
; Called/jumped from: $189E
$18D0  A2 5A     LDX #$5A                
$18D2  A0 39     LDY #$39                
$18D4  20 91 08  JSR PRINT_ZSTRING_XY    
$18D7  AE D8 3D  LDX $3DD8               
$18DA  BD CF 3F  LDA $3FCF,X             
$18DD  20 A8 17  JSR L_17A8              
$18E0  A2 D4     LDX #$D4                
$18E2  A0 38     LDY #$38                
$18E4  4C 91 08  JMP PRINT_ZSTRING_XY    

L_18E7:
; Called/jumped from: $18A5
$18E7  A2 B4     LDX #$B4                
$18E9  A0 38     LDY #$38                
$18EB  4C 91 08  JMP PRINT_ZSTRING_XY    

L_18EE:
; Called/jumped from: $18AC
$18EE  A2 1D     LDX #$1D                
$18F0  A0 3B     LDY #$3B                
$18F2  20 91 08  JSR PRINT_ZSTRING_XY    
$18F5  AE D8 3D  LDX $3DD8               
$18F8  BD CF 3F  LDA $3FCF,X             
$18FB  20 A8 17  JSR L_17A8              
$18FE  A2 23     LDX #$23                
$1900  A0 3B     LDY #$3B                
$1902  4C 91 08  JMP PRINT_ZSTRING_XY    

L_1905:
; Called/jumped from: $16FD
$1905  8D E3 3C  STA $3CE3               
$1908  8E D8 3D  STX $3DD8               
$190B  BD B5 3F  LDA $3FB5,X             
$190E  C9 04     CMP #$04                
$1910  D0 03     BNE L_1915              
$1912  4C 5A 19  JMP L_195A              

L_1915:
$1915  C9 03     CMP #$03                
$1917  D0 03     BNE L_191C              
$1919  4C 72 19  JMP L_1972              

L_191C:
$191C  C9 02     CMP #$02                
$191E  D0 03     BNE L_1923              
$1920  4C 7C 19  JMP L_197C              

L_1923:
$1923  BD E9 3F  LDA $3FE9,X             
$1926  C9 01     CMP #$01                
$1928  D0 03     BNE L_192D              
$192A  4C 3B 19  JMP L_193B              

L_192D:
$192D  C9 02     CMP #$02                
$192F  D0 03     BNE L_1934              
$1931  4C 42 19  JMP L_1942              

L_1934:
$1934  A9 11     LDA #$11                
$1936  F0 03     BEQ L_193B              
$1938  4C 44 19  JMP L_1944              

L_193B:
; Called/jumped from: $192A
$193B  A9 0C     LDA #$0C                
$193D  F0 03     BEQ L_1942              
$193F  4C 44 19  JMP L_1944              

L_1942:
; Called/jumped from: $1931
$1942  A9 13     LDA #$13                

L_1944:
; Called/jumped from: $193F, $1938
$1944  8D E2 3C  STA $3CE2               
$1947  AE D8 3D  LDX $3DD8               
$194A  BD CF 3F  LDA $3FCF,X             
$194D  C9 0A     CMP #$0A                
$194F  B0 03     BCS L_1954              
$1951  4C 81 19  JMP L_1981              

L_1954:
$1954  EE E2 3C  INC $3CE2               
$1957  4C 81 19  JMP L_1981              

L_195A:
; Called/jumped from: $1912
$195A  A9 15     LDA #$15                
$195C  8D E2 3C  STA $3CE2               
$195F  AE D8 3D  LDX $3DD8               
$1962  BD CF 3F  LDA $3FCF,X             
$1965  C9 0A     CMP #$0A                
$1967  B0 03     BCS L_196C              
$1969  4C 81 19  JMP L_1981              

L_196C:
$196C  EE E2 3C  INC $3CE2               
$196F  4C 81 19  JMP L_1981              

L_1972:
; Called/jumped from: $1919
$1972  A9 0F     LDA #$0F                
$1974  8D E2 3C  STA $3CE2               
$1977  F0 03     BEQ L_197C              
$1979  4C 81 19  JMP L_1981              

L_197C:
; Called/jumped from: $1920
$197C  A9 20     LDA #$20                
$197E  8D E2 3C  STA $3CE2               

L_1981:
; Called/jumped from: $1969, $1979, $196F, $1951, $1957
$1981  A9 28     LDA #$28                
$1983  38        SEC                     
$1984  ED E2 3C  SBC $3CE2               
$1987  4A        LSR A                   
$1988  A8        TAY                     
$1989  AE E3 3C  LDX $3CE3               
$198C  20 73 08  JSR SET_CURSOR          
$198F  AE D8 3D  LDX $3DD8               
$1992  4C 94 18  JMP L_1894              

L_1995:
; Called/jumped from: $14DE
$1995  BD C8 3C  LDA $3CC8,X             
$1998  A8        TAY                     
$1999  A2 00     LDX #$00                

L_199B:
; Called/jumped from: $19B3
$199B  B9 E5 3E  LDA $3EE5,Y             
$199E  D0 03     BNE L_19A3              
$19A0  4C B6 19  JMP L_19B6              

L_19A3:
$19A3  98        TYA                     
$19A4  48        PHA                     
$19A5  B9 E5 3E  LDA $3EE5,Y             
$19A8  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$19AB  68        PLA                     
$19AC  A8        TAY                     
$19AD  C8        INY                     
$19AE  E8        INX                     
$19AF  E0 07     CPX #$07                
$19B1  B0 03     BCS L_19B6              
$19B3  4C 9B 19  JMP L_199B              

L_19B6:
; Called/jumped from: $19A0
$19B6  60        RTS                     

L_19B7:
; Called/jumped from: $1498
$19B7  8E D7 3D  STX $3DD7               
$19BA  BD B5 3F  LDA $3FB5,X             
$19BD  C9 04     CMP #$04                
$19BF  D0 03     BNE L_19C4              
$19C1  4C E1 19  JMP L_19E1              

L_19C4:
$19C4  C9 03     CMP #$03                
$19C6  D0 03     BNE L_19CB              
$19C8  4C EA 19  JMP L_19EA              

L_19CB:
$19CB  C9 02     CMP #$02                
$19CD  D0 03     BNE L_19D2              
$19CF  4C ED 19  JMP L_19ED              

L_19D2:
$19D2  BD CF 3F  LDA $3FCF,X             
$19D5  8D CE 3D  STA $3DCE               
$19D8  BD E9 3F  LDA $3FE9,X             
$19DB  8D D0 3D  STA $3DD0               
$19DE  4C 09 23  JMP L_2309              

L_19E1:
; Called/jumped from: $19C1
$19E1  BD CF 3F  LDA $3FCF,X             
$19E4  8D CE 3D  STA $3DCE               
$19E7  4C C1 1E  JMP L_1EC1              

L_19EA:
; Called/jumped from: $19C8
$19EA  4C 15 1B  JMP L_1B15              

L_19ED:
; Called/jumped from: $19CF
$19ED  BD CF 3F  LDA $3FCF,X             
$19F0  8D CF 3D  STA $3DCF               
$19F3  4C 9A 29  JMP L_299A              

L_19F6:
; Called/jumped from: $15DE, $1703
$19F6  8E D7 3D  STX $3DD7               
$19F9  BD B5 3F  LDA $3FB5,X             
$19FC  C9 04     CMP #$04                
$19FE  D0 03     BNE L_1A03              
$1A00  4C 20 1A  JMP L_1A20              

L_1A03:
$1A03  C9 03     CMP #$03                
$1A05  D0 03     BNE L_1A0A              
$1A07  4C 29 1A  JMP L_1A29              

L_1A0A:
$1A0A  C9 02     CMP #$02                
$1A0C  D0 03     BNE L_1A11              
$1A0E  4C 2C 1A  JMP L_1A2C              

L_1A11:
$1A11  BD CF 3F  LDA $3FCF,X             
$1A14  8D CE 3D  STA $3DCE               
$1A17  BD E9 3F  LDA $3FE9,X             
$1A1A  8D D0 3D  STA $3DD0               
$1A1D  4C A1 24  JMP L_24A1              

L_1A20:
; Called/jumped from: $1A00
$1A20  BD CF 3F  LDA $3FCF,X             
$1A23  8D CE 3D  STA $3DCE               
$1A26  4C EB 20  JMP L_20EB              

L_1A29:
; Called/jumped from: $1A07
$1A29  4C 35 1A  JMP L_1A35              

L_1A2C:
; Called/jumped from: $1A0E
$1A2C  BD CF 3F  LDA $3FCF,X             
$1A2F  8D CF 3D  STA $3DCF               
$1A32  4C 06 2B  JMP L_2B06              

L_1A35:
; Called/jumped from: $1A29
$1A35  A9 00     LDA #$00                
$1A37  8D D1 3D  STA $3DD1               
$1A3A  8D 38 3D  STA $3D38               
$1A3D  AD 1D DF  LDA $DF1D                ; Ultimate command interface data
$1A40  29 7F     AND #$7F                
$1A42  C9 49     CMP #$49                
$1A44  F0 03     BEQ L_1A49              
$1A46  4C 14 1B  JMP L_1B14              

L_1A49:
$1A49  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1A4C  29 30     AND #$30                
$1A4E  F0 03     BEQ L_1A53              
$1A50  4C 14 1B  JMP L_1B14              

L_1A53:
$1A53  A9 01     LDA #$01                
$1A55  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A58  A9 27     LDA #$27                
$1A5A  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A5D  AD E9 3C  LDA $3CE9               
$1A60  18        CLC                     
$1A61  69 64     ADC #$64                
$1A63  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A66  AD EA 3C  LDA $3CEA               
$1A69  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A6C  AD EB 3C  LDA $3CEB               
$1A6F  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A72  AD EC 3C  LDA $3CEC               
$1A75  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A78  AD ED 3C  LDA $3CED               
$1A7B  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A7E  AD EE 3C  LDA $3CEE               
$1A81  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1A84  A9 01     LDA #$01                
$1A86  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1A89  A5 A2     LDA $A2                  ; jiffy clock low byte
$1A8B  8D 35 3D  STA $3D35               

L_1A8E:
; Called/jumped from: $1AA7
$1A8E  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1A91  8D 36 3D  STA $3D36               
$1A94  29 30     AND #$30                
$1A96  C9 20     CMP #$20                
$1A98  90 03     BCC L_1A9D              
$1A9A  4C B0 1A  JMP L_1AB0              

L_1A9D:
$1A9D  A5 A2     LDA $A2                  ; jiffy clock low byte
$1A9F  38        SEC                     
$1AA0  ED 35 3D  SBC $3D35               
$1AA3  C9 1E     CMP #$1E                
$1AA5  B0 03     BCS L_1AAA              
$1AA7  4C 8E 1A  JMP L_1A8E              

L_1AAA:
$1AAA  A9 04     LDA #$04                
$1AAC  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1AAF  60        RTS                     

L_1AB0:
; Called/jumped from: $1A9A, $1AC0, $1AD7, $1AE0
$1AB0  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1AB3  8D 36 3D  STA $3D36               
$1AB6  29 80     AND #$80                
$1AB8  D0 03     BNE L_1ABD              
$1ABA  4C C3 1A  JMP L_1AC3              

L_1ABD:
$1ABD  AD 1E DF  LDA $DF1E               
$1AC0  4C B0 1A  JMP L_1AB0              

L_1AC3:
; Called/jumped from: $1ABA
$1AC3  AD 36 3D  LDA $3D36               
$1AC6  29 40     AND #$40                
$1AC8  D0 03     BNE L_1ACD              
$1ACA  4C E3 1A  JMP L_1AE3              

L_1ACD:
$1ACD  AD 1F DF  LDA $DF1F               
$1AD0  AE 38 3D  LDX $3D38               
$1AD3  E0 02     CPX #$02                
$1AD5  90 03     BCC L_1ADA              
$1AD7  4C B0 1A  JMP L_1AB0              

L_1ADA:
$1ADA  9D 5A 3D  STA $3D5A,X             
$1ADD  EE 38 3D  INC $3D38               
$1AE0  4C B0 1A  JMP L_1AB0              

L_1AE3:
; Called/jumped from: $1ACA
$1AE3  A9 02     LDA #$02                
$1AE5  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1AE8  AD 38 3D  LDA $3D38               
$1AEB  C9 02     CMP #$02                
$1AED  B0 03     BCS L_1AF2              
$1AEF  4C 14 1B  JMP L_1B14              

L_1AF2:
$1AF2  AD 5A 3D  LDA $3D5A               
$1AF5  C9 30     CMP #$30                
$1AF7  F0 03     BEQ L_1AFC              
$1AF9  4C 14 1B  JMP L_1B14              

L_1AFC:
$1AFC  AD 5B 3D  LDA $3D5B               
$1AFF  C9 30     CMP #$30                
$1B01  F0 03     BEQ L_1B06              
$1B03  4C 14 1B  JMP L_1B14              

L_1B06:
$1B06  20 15 1B  JSR L_1B15              
$1B09  AD D1 3D  LDA $3DD1               
$1B0C  D0 03     BNE L_1B11              
$1B0E  4C 14 1B  JMP L_1B14              

L_1B11:
$1B11  20 3C 25  JSR L_253C              

L_1B14:
; Called/jumped from: $1A46, $1A50, $1AEF, $1AF9, $1B03, $1B0E
$1B14  60        RTS                     

L_1B15:
; Called/jumped from: $111B, $0EA7, $0D64, $0D78, $19EA, $1B06
$1B15  A9 00     LDA #$00                
$1B17  8D D1 3D  STA $3DD1               
$1B1A  8D 37 3D  STA $3D37               
$1B1D  8D 38 3D  STA $3D38               
$1B20  8D 39 3D  STA $3D39               
$1B23  AD 1D DF  LDA $DF1D                ; Ultimate command interface data
$1B26  29 7F     AND #$7F                
$1B28  C9 49     CMP #$49                
$1B2A  F0 03     BEQ L_1B2F              
$1B2C  4C EC 1B  JMP L_1BEC              

L_1B2F:
$1B2F  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1B32  29 30     AND #$30                
$1B34  F0 03     BEQ L_1B39              
$1B36  4C EC 1B  JMP L_1BEC              

L_1B39:
$1B39  A9 01     LDA #$01                
$1B3B  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1B3E  A9 26     LDA #$26                
$1B40  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1B43  A9 01     LDA #$01                
$1B45  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$1B48  A9 01     LDA #$01                
$1B4A  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1B4D  A5 A2     LDA $A2                  ; jiffy clock low byte
$1B4F  8D 35 3D  STA $3D35               

L_1B52:
; Called/jumped from: $1B6B
$1B52  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1B55  8D 36 3D  STA $3D36               
$1B58  29 30     AND #$30                
$1B5A  C9 20     CMP #$20                
$1B5C  90 03     BCC L_1B61              
$1B5E  4C 74 1B  JMP L_1B74              

L_1B61:
$1B61  A5 A2     LDA $A2                  ; jiffy clock low byte
$1B63  38        SEC                     
$1B64  ED 35 3D  SBC $3D35               
$1B67  C9 1E     CMP #$1E                
$1B69  B0 03     BCS L_1B6E              
$1B6B  4C 52 1B  JMP L_1B52              

L_1B6E:
$1B6E  A9 04     LDA #$04                
$1B70  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1B73  60        RTS                     

L_1B74:
; Called/jumped from: $1B5E, $1B94, $1BAB, $1BB4
$1B74  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$1B77  8D 36 3D  STA $3D36               
$1B7A  29 80     AND #$80                
$1B7C  D0 03     BNE L_1B81              
$1B7E  4C 97 1B  JMP L_1B97              

L_1B81:
$1B81  AD 1E DF  LDA $DF1E               
$1B84  AE 37 3D  LDX $3D37               
$1B87  E0 1F     CPX #$1F                
$1B89  90 03     BCC L_1B8E              
$1B8B  4C 94 1B  JMP L_1B94              

L_1B8E:
$1B8E  9D 3A 3D  STA $3D3A,X             
$1B91  EE 37 3D  INC $3D37               

L_1B94:
; Called/jumped from: $1B8B
$1B94  4C 74 1B  JMP L_1B74              

L_1B97:
; Called/jumped from: $1B7E
$1B97  AD 36 3D  LDA $3D36               
$1B9A  29 40     AND #$40                
$1B9C  D0 03     BNE L_1BA1              
$1B9E  4C B7 1B  JMP L_1BB7              

L_1BA1:
$1BA1  AD 1F DF  LDA $DF1F               
$1BA4  AE 38 3D  LDX $3D38               
$1BA7  E0 02     CPX #$02                
$1BA9  90 03     BCC L_1BAE              
$1BAB  4C 74 1B  JMP L_1B74              

L_1BAE:
$1BAE  9D 5A 3D  STA $3D5A,X             
$1BB1  EE 38 3D  INC $3D38               
$1BB4  4C 74 1B  JMP L_1B74              

L_1BB7:
; Called/jumped from: $1B9E
$1BB7  A9 02     LDA #$02                
$1BB9  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$1BBC  AD 38 3D  LDA $3D38               
$1BBF  C9 02     CMP #$02                
$1BC1  B0 03     BCS L_1BC6              
$1BC3  4C EC 1B  JMP L_1BEC              

L_1BC6:
$1BC6  AD 5A 3D  LDA $3D5A               
$1BC9  C9 30     CMP #$30                
$1BCB  F0 03     BEQ L_1BD0              
$1BCD  4C EC 1B  JMP L_1BEC              

L_1BD0:
$1BD0  AD 5B 3D  LDA $3D5B               
$1BD3  C9 30     CMP #$30                
$1BD5  F0 03     BEQ L_1BDA              
$1BD7  4C EC 1B  JMP L_1BEC              

L_1BDA:
$1BDA  A9 01     LDA #$01                
$1BDC  8D 39 3D  STA $3D39               
$1BDF  AD 37 3D  LDA $3D37               
$1BE2  C9 17     CMP #$17                
$1BE4  B0 03     BCS L_1BE9              
$1BE6  4C EC 1B  JMP L_1BEC              

L_1BE9:
$1BE9  20 ED 1B  JSR L_1BED              

L_1BEC:
; Called/jumped from: $1B2C, $1B36, $1BC3, $1BCD, $1BD7, $1BE6
$1BEC  60        RTS                     

L_1BED:
; Called/jumped from: $1BE9
$1BED  A9 00     LDA #$00                
$1BEF  8D D1 3D  STA $3DD1               
$1BF2  AD 3D 3D  LDA $3D3D               
$1BF5  C9 20     CMP #$20                
$1BF7  F0 03     BEQ L_1BFC              
$1BF9  4C 2A 1D  JMP L_1D2A              

L_1BFC:
$1BFC  AD 42 3D  LDA $3D42               
$1BFF  C9 2F     CMP #$2F                
$1C01  F0 03     BEQ L_1C06              
$1C03  4C 2A 1D  JMP L_1D2A              

L_1C06:
$1C06  AD 45 3D  LDA $3D45               
$1C09  C9 2F     CMP #$2F                
$1C0B  F0 03     BEQ L_1C10              
$1C0D  4C 2A 1D  JMP L_1D2A              

L_1C10:
$1C10  AD 48 3D  LDA $3D48               
$1C13  C9 20     CMP #$20                
$1C15  F0 03     BEQ L_1C1A              
$1C17  4C 2A 1D  JMP L_1D2A              

L_1C1A:
$1C1A  AD 4B 3D  LDA $3D4B               
$1C1D  C9 3A     CMP #$3A                
$1C1F  F0 03     BEQ L_1C24              
$1C21  4C 2A 1D  JMP L_1D2A              

L_1C24:
$1C24  AD 4E 3D  LDA $3D4E               
$1C27  C9 3A     CMP #$3A                
$1C29  F0 03     BEQ L_1C2E              
$1C2B  4C 2A 1D  JMP L_1D2A              

L_1C2E:
$1C2E  AD 3E 3D  LDA $3D3E               
$1C31  C9 32     CMP #$32                
$1C33  F0 03     BEQ L_1C38              
$1C35  4C 2A 1D  JMP L_1D2A              

L_1C38:
$1C38  AD 3F 3D  LDA $3D3F               
$1C3B  C9 30     CMP #$30                
$1C3D  F0 03     BEQ L_1C42              
$1C3F  4C 2A 1D  JMP L_1D2A              

L_1C42:
$1C42  A2 00     LDX #$00                

L_1C44:
; Called/jumped from: $1C9A
$1C44  AD 3A 3D  LDA $3D3A               
$1C47  29 DF     AND #$DF                
$1C49  DD 97 3C  CMP $3C97,X             
$1C4C  F0 03     BEQ L_1C51              
$1C4E  4C 91 1C  JMP L_1C91              

L_1C51:
$1C51  AD 3B 3D  LDA $3D3B               
$1C54  29 DF     AND #$DF                
$1C56  DD 98 3C  CMP $3C98,X             
$1C59  F0 03     BEQ L_1C5E              
$1C5B  4C 91 1C  JMP L_1C91              

L_1C5E:
$1C5E  AD 3C 3D  LDA $3D3C               
$1C61  29 DF     AND #$DF                
$1C63  DD 99 3C  CMP $3C99,X             
$1C66  F0 03     BEQ L_1C6B              
$1C68  4C 91 1C  JMP L_1C91              

L_1C6B:
$1C6B  8A        TXA                     
$1C6C  8D 0E 40  STA $400E               
$1C6F  A9 00     LDA #$00                
$1C71  8D 0F 40  STA $400F               

L_1C74:
; Called/jumped from: $1C85
$1C74  AD 0E 40  LDA $400E               
$1C77  D0 03     BNE L_1C7C              
$1C79  4C 88 1C  JMP L_1C88              

L_1C7C:
$1C7C  38        SEC                     
$1C7D  E9 03     SBC #$03                
$1C7F  8D 0E 40  STA $400E               
$1C82  EE 0F 40  INC $400F               
$1C85  4C 74 1C  JMP L_1C74              

L_1C88:
; Called/jumped from: $1C79
$1C88  AD 0F 40  LDA $400F               
$1C8B  8D DB 3D  STA $3DDB               
$1C8E  4C 9E 1C  JMP L_1C9E              

L_1C91:
; Called/jumped from: $1C4E, $1C5B, $1C68
$1C91  8A        TXA                     
$1C92  18        CLC                     
$1C93  69 03     ADC #$03                
$1C95  AA        TAX                     
$1C96  E0 15     CPX #$15                
$1C98  B0 03     BCS L_1C9D              
$1C9A  4C 44 1C  JMP L_1C44              

L_1C9D:
$1C9D  60        RTS                     

L_1C9E:
; Called/jumped from: $1C8E
$1C9E  A0 06     LDY #$06                
$1CA0  20 2B 1D  JSR L_1D2B              
$1CA3  B0 03     BCS L_1CA8              
$1CA5  4C 2A 1D  JMP L_1D2A              

L_1CA8:
$1CA8  8D DC 3D  STA $3DDC               
$1CAB  A0 09     LDY #$09                
$1CAD  20 2B 1D  JSR L_1D2B              
$1CB0  B0 03     BCS L_1CB5              
$1CB2  4C 2A 1D  JMP L_1D2A              

L_1CB5:
$1CB5  C9 01     CMP #$01                
$1CB7  B0 03     BCS L_1CBC              
$1CB9  4C 2A 1D  JMP L_1D2A              

L_1CBC:
$1CBC  C9 0D     CMP #$0D                
$1CBE  90 03     BCC L_1CC3              
$1CC0  4C 2A 1D  JMP L_1D2A              

L_1CC3:
$1CC3  8D DD 3D  STA $3DDD               
$1CC6  A0 0C     LDY #$0C                
$1CC8  20 2B 1D  JSR L_1D2B              
$1CCB  B0 03     BCS L_1CD0              
$1CCD  4C 2A 1D  JMP L_1D2A              

L_1CD0:
$1CD0  C9 01     CMP #$01                
$1CD2  B0 03     BCS L_1CD7              
$1CD4  4C 2A 1D  JMP L_1D2A              

L_1CD7:
$1CD7  C9 20     CMP #$20                
$1CD9  90 03     BCC L_1CDE              
$1CDB  4C 2A 1D  JMP L_1D2A              

L_1CDE:
$1CDE  8D DE 3D  STA $3DDE               
$1CE1  A0 0F     LDY #$0F                
$1CE3  20 2B 1D  JSR L_1D2B              
$1CE6  B0 03     BCS L_1CEB              
$1CE8  4C 2A 1D  JMP L_1D2A              

L_1CEB:
$1CEB  C9 18     CMP #$18                
$1CED  90 03     BCC L_1CF2              
$1CEF  4C 2A 1D  JMP L_1D2A              

L_1CF2:
$1CF2  8D DF 3D  STA $3DDF               
$1CF5  A0 12     LDY #$12                
$1CF7  20 2B 1D  JSR L_1D2B              
$1CFA  B0 03     BCS L_1CFF              
$1CFC  4C 2A 1D  JMP L_1D2A              

L_1CFF:
$1CFF  C9 3C     CMP #$3C                
$1D01  90 03     BCC L_1D06              
$1D03  4C 2A 1D  JMP L_1D2A              

L_1D06:
$1D06  8D E0 3D  STA $3DE0               
$1D09  A0 15     LDY #$15                
$1D0B  20 2B 1D  JSR L_1D2B              
$1D0E  B0 03     BCS L_1D13              
$1D10  4C 2A 1D  JMP L_1D2A              

L_1D13:
$1D13  C9 3C     CMP #$3C                
$1D15  90 03     BCC L_1D1A              
$1D17  4C 2A 1D  JMP L_1D2A              

L_1D1A:
$1D1A  8D E1 3D  STA $3DE1               
$1D1D  AD 39 3D  LDA $3D39               
$1D20  D0 03     BNE L_1D25              
$1D22  4C 2A 1D  JMP L_1D2A              

L_1D25:
$1D25  A9 01     LDA #$01                
$1D27  8D D1 3D  STA $3DD1               

L_1D2A:
; Called/jumped from: $1BF9, $1C03, $1C0D, $1C17, $1C21, $1C2B, $1C35, $1C3F, $1CA5, $1CB2, $1CB9, $1CC0, $1CCD, $1CD4, $1CDB, $1CE8, $1CEF, $1CFC, $1D03, $1D10
$1D2A  60        RTS                     

L_1D2B:
; Called/jumped from: $1CA0, $1CAD, $1CC8, $1CE3, $1CF7, $1D0B
$1D2B  B9 3A 3D  LDA $3D3A,Y             
$1D2E  C9 30     CMP #$30                
$1D30  B0 03     BCS L_1D35              
$1D32  4C 6D 1D  JMP L_1D6D              

L_1D35:
$1D35  C9 3A     CMP #$3A                
$1D37  90 03     BCC L_1D3C              
$1D39  4C 6D 1D  JMP L_1D6D              

L_1D3C:
$1D3C  38        SEC                     
$1D3D  E9 30     SBC #$30                
$1D3F  8D 0E 40  STA $400E               
$1D42  C8        INY                     
$1D43  B9 3A 3D  LDA $3D3A,Y             
$1D46  C9 30     CMP #$30                
$1D48  B0 03     BCS L_1D4D              
$1D4A  4C 6D 1D  JMP L_1D6D              

L_1D4D:
$1D4D  C9 3A     CMP #$3A                
$1D4F  90 03     BCC L_1D54              
$1D51  4C 6D 1D  JMP L_1D6D              

L_1D54:
$1D54  38        SEC                     
$1D55  E9 30     SBC #$30                
$1D57  8D 0F 40  STA $400F               
$1D5A  AD 0E 40  LDA $400E               
$1D5D  0A        ASL A                   
$1D5E  8D 0D 40  STA $400D               
$1D61  0A        ASL A                   
$1D62  0A        ASL A                   
$1D63  18        CLC                     
$1D64  6D 0D 40  ADC $400D               
$1D67  18        CLC                     
$1D68  6D 0F 40  ADC $400F               
$1D6B  38        SEC                     
$1D6C  60        RTS                     

L_1D6D:
; Called/jumped from: $1D32, $1D39, $1D4A, $1D51
$1D6D  18        CLC                     
$1D6E  60        RTS                     

L_1D6F:
; Called/jumped from: $0DFC, $11F7
$1D6F  A9 00     LDA #$00                
$1D71  8D D1 3D  STA $3DD1               
$1D74  8D 5C 3D  STA $3D5C               
$1D77  8D 5D 3D  STA $3D5D               
$1D7A  20 14 22  JSR L_2214              
$1D7D  AD D1 3D  LDA $3DD1               
$1D80  D0 03     BNE L_1D85              
$1D82  4C 01 1E  JMP L_1E01              

L_1D85:
$1D85  A9 55     LDA #$55                
$1D87  20 A8 FF  JSR $FFA8               
$1D8A  A9 49     LDA #$49                
$1D8C  20 A8 FF  JSR $FFA8               
$1D8F  20 AE FF  JSR $FFAE               
$1D92  A5 90     LDA $90                 
$1D94  29 BF     AND #$BF                
$1D96  F0 03     BEQ L_1D9B              
$1D98  4C ED 1D  JMP L_1DED              

L_1D9B:
$1D9B  20 66 22  JSR L_2266              
$1D9E  AD D1 3D  LDA $3DD1               
$1DA1  D0 03     BNE L_1DA6              
$1DA3  4C ED 1D  JMP L_1DED              

L_1DA6:
; Called/jumped from: $1DE7
$1DA6  20 A5 FF  JSR $FFA5               
$1DA9  AE 5C 3D  LDX $3D5C               
$1DAC  E0 50     CPX #$50                
$1DAE  90 03     BCC L_1DB3              
$1DB0  4C B6 1D  JMP L_1DB6              

L_1DB3:
$1DB3  9D 5E 3D  STA $3D5E,X             

L_1DB6:
; Called/jumped from: $1DB0
$1DB6  EE 5C 3D  INC $3D5C               
$1DB9  A5 90     LDA $90                 
$1DBB  29 BF     AND #$BF                
$1DBD  D0 03     BNE L_1DC2              
$1DBF  4C C7 1D  JMP L_1DC7              

L_1DC2:
$1DC2  A9 01     LDA #$01                
$1DC4  8D 5D 3D  STA $3D5D               

L_1DC7:
; Called/jumped from: $1DBF
$1DC7  A5 90     LDA $90                 
$1DC9  29 40     AND #$40                
$1DCB  F0 03     BEQ L_1DD0              
$1DCD  4C EA 1D  JMP L_1DEA              

L_1DD0:
$1DD0  AD 5C 3D  LDA $3D5C               
$1DD3  C9 64     CMP #$64                
$1DD5  B0 03     BCS L_1DDA              
$1DD7  4C E2 1D  JMP L_1DE2              

L_1DDA:
$1DDA  A9 01     LDA #$01                
$1DDC  8D 5D 3D  STA $3D5D               
$1DDF  4C EA 1D  JMP L_1DEA              

L_1DE2:
; Called/jumped from: $1DD7
$1DE2  AD 5D 3D  LDA $3D5D               
$1DE5  D0 03     BNE L_1DEA              
$1DE7  4C A6 1D  JMP L_1DA6              

L_1DEA:
; Called/jumped from: $1DCD, $1DDF
$1DEA  20 AB FF  JSR $FFAB               

L_1DED:
; Called/jumped from: $1D98, $1DA3
$1DED  20 46 22  JSR L_2246              
$1DF0  AD 5D 3D  LDA $3D5D               
$1DF3  F0 03     BEQ L_1DF8              
$1DF5  4C FC 1D  JMP L_1DFC              

L_1DF8:
$1DF8  20 02 1E  JSR L_1E02              
$1DFB  60        RTS                     

L_1DFC:
; Called/jumped from: $1DF5
$1DFC  A9 00     LDA #$00                
$1DFE  8D D1 3D  STA $3DD1               

L_1E01:
; Called/jumped from: $1D82
$1E01  60        RTS                     

L_1E02:
; Called/jumped from: $1DF8
$1E02  A9 00     LDA #$00                
$1E04  8D D1 3D  STA $3DD1               
$1E07  A2 00     LDX #$00                

L_1E09:
; Called/jumped from: $1EB7
$1E09  EC 5C 3D  CPX $3D5C               
$1E0C  90 03     BCC L_1E11              
$1E0E  4C BA 1E  JMP L_1EBA              

L_1E11:
$1E11  E0 4B     CPX #$4B                
$1E13  90 03     BCC L_1E18              
$1E15  4C BA 1E  JMP L_1EBA              

L_1E18:
$1E18  8A        TXA                     
$1E19  18        CLC                     
$1E1A  69 06     ADC #$06                
$1E1C  CD 5C 3D  CMP $3D5C               
$1E1F  B0 03     BCS L_1E24              
$1E21  4C 2C 1E  JMP L_1E2C              

L_1E24:
$1E24  D0 03     BNE L_1E29              
$1E26  4C 2C 1E  JMP L_1E2C              

L_1E29:
$1E29  4C 72 1E  JMP L_1E72              

L_1E2C:
; Called/jumped from: $1E21, $1E26
$1E2C  BD 5E 3D  LDA $3D5E,X             
$1E2F  29 DF     AND #$DF                
$1E31  C9 53     CMP #$53                
$1E33  F0 03     BEQ L_1E38              
$1E35  4C 72 1E  JMP L_1E72              

L_1E38:
$1E38  BD 5F 3D  LDA $3D5F,X             
$1E3B  29 DF     AND #$DF                
$1E3D  C9 44     CMP #$44                
$1E3F  F0 03     BEQ L_1E44              
$1E41  4C 72 1E  JMP L_1E72              

L_1E44:
$1E44  BD 60 3D  LDA $3D60,X             
$1E47  C9 32     CMP #$32                
$1E49  F0 03     BEQ L_1E4E              
$1E4B  4C 72 1E  JMP L_1E72              

L_1E4E:
$1E4E  BD 61 3D  LDA $3D61,X             
$1E51  29 DF     AND #$DF                
$1E53  C9 49     CMP #$49                
$1E55  F0 03     BEQ L_1E5A              
$1E57  4C 72 1E  JMP L_1E72              

L_1E5A:
$1E5A  BD 62 3D  LDA $3D62,X             
$1E5D  29 DF     AND #$DF                
$1E5F  C9 45     CMP #$45                
$1E61  F0 03     BEQ L_1E66              
$1E63  4C 72 1E  JMP L_1E72              

L_1E66:
$1E66  BD 63 3D  LDA $3D63,X             
$1E69  29 DF     AND #$DF                
$1E6B  C9 43     CMP #$43                
$1E6D  D0 03     BNE L_1E72              
$1E6F  4C BB 1E  JMP L_1EBB              

L_1E72:
; Called/jumped from: $1E35, $1E29, $1E41, $1E4B, $1E57, $1E63
$1E72  8A        TXA                     
$1E73  18        CLC                     
$1E74  69 04     ADC #$04                
$1E76  CD 5C 3D  CMP $3D5C               
$1E79  B0 03     BCS L_1E7E              
$1E7B  4C 86 1E  JMP L_1E86              

L_1E7E:
$1E7E  D0 03     BNE L_1E83              
$1E80  4C 86 1E  JMP L_1E86              

L_1E83:
$1E83  4C B6 1E  JMP L_1EB6              

L_1E86:
; Called/jumped from: $1E7B, $1E80
$1E86  BD 5E 3D  LDA $3D5E,X             
$1E89  29 DF     AND #$DF                
$1E8B  C9 55     CMP #$55                
$1E8D  F0 03     BEQ L_1E92              
$1E8F  4C B6 1E  JMP L_1EB6              

L_1E92:
$1E92  BD 5F 3D  LDA $3D5F,X             
$1E95  29 DF     AND #$DF                
$1E97  C9 49     CMP #$49                
$1E99  F0 03     BEQ L_1E9E              
$1E9B  4C B6 1E  JMP L_1EB6              

L_1E9E:
$1E9E  BD 60 3D  LDA $3D60,X             
$1EA1  29 DF     AND #$DF                
$1EA3  C9 45     CMP #$45                
$1EA5  F0 03     BEQ L_1EAA              
$1EA7  4C B6 1E  JMP L_1EB6              

L_1EAA:
$1EAA  BD 61 3D  LDA $3D61,X             
$1EAD  29 DF     AND #$DF                
$1EAF  C9 43     CMP #$43                
$1EB1  D0 03     BNE L_1EB6              
$1EB3  4C BB 1E  JMP L_1EBB              

L_1EB6:
; Called/jumped from: $1E8F, $1E83, $1E9B, $1EA7
$1EB6  E8        INX                     
$1EB7  4C 09 1E  JMP L_1E09              

L_1EBA:
; Called/jumped from: $1E0E, $1E15
$1EBA  60        RTS                     

L_1EBB:
; Called/jumped from: $1E6F, $1EB3
$1EBB  A9 01     LDA #$01                
$1EBD  8D D1 3D  STA $3DD1               
$1EC0  60        RTS                     

L_1EC1:
; Called/jumped from: $215C, $0EA1, $19E7, $0E07, $0E1B, $1202
$1EC1  A9 00     LDA #$00                
$1EC3  8D D1 3D  STA $3DD1               
$1EC6  8D 5C 3D  STA $3D5C               
$1EC9  8D 5D 3D  STA $3D5D               
$1ECC  20 14 22  JSR L_2214              
$1ECF  AD D1 3D  LDA $3DD1               
$1ED2  D0 03     BNE L_1ED7              
$1ED4  4C 67 1F  JMP L_1F67              

L_1ED7:
$1ED7  A9 54     LDA #$54                
$1ED9  20 A8 FF  JSR $FFA8               
$1EDC  A9 2D     LDA #$2D                
$1EDE  20 A8 FF  JSR $FFA8               
$1EE1  A9 52     LDA #$52                
$1EE3  20 A8 FF  JSR $FFA8               
$1EE6  A9 49     LDA #$49                
$1EE8  20 A8 FF  JSR $FFA8               
$1EEB  20 AE FF  JSR $FFAE               
$1EEE  A5 90     LDA $90                 
$1EF0  29 BF     AND #$BF                
$1EF2  F0 03     BEQ L_1EF7              
$1EF4  4C 49 1F  JMP L_1F49              

L_1EF7:
$1EF7  20 66 22  JSR L_2266              
$1EFA  AD D1 3D  LDA $3DD1               
$1EFD  D0 03     BNE L_1F02              
$1EFF  4C 49 1F  JMP L_1F49              

L_1F02:
; Called/jumped from: $1F43
$1F02  20 A5 FF  JSR $FFA5               
$1F05  AE 5C 3D  LDX $3D5C               
$1F08  E0 20     CPX #$20                
$1F0A  90 03     BCC L_1F0F              
$1F0C  4C 12 1F  JMP L_1F12              

L_1F0F:
$1F0F  9D AE 3D  STA $3DAE,X             

L_1F12:
; Called/jumped from: $1F0C
$1F12  EE 5C 3D  INC $3D5C               
$1F15  A5 90     LDA $90                 
$1F17  29 BF     AND #$BF                
$1F19  D0 03     BNE L_1F1E              
$1F1B  4C 23 1F  JMP L_1F23              

L_1F1E:
$1F1E  A9 01     LDA #$01                
$1F20  8D 5D 3D  STA $3D5D               

L_1F23:
; Called/jumped from: $1F1B
$1F23  A5 90     LDA $90                 
$1F25  29 40     AND #$40                
$1F27  F0 03     BEQ L_1F2C              
$1F29  4C 46 1F  JMP L_1F46              

L_1F2C:
$1F2C  AD 5C 3D  LDA $3D5C               
$1F2F  C9 50     CMP #$50                
$1F31  B0 03     BCS L_1F36              
$1F33  4C 3E 1F  JMP L_1F3E              

L_1F36:
$1F36  A9 01     LDA #$01                
$1F38  8D 5D 3D  STA $3D5D               
$1F3B  4C 46 1F  JMP L_1F46              

L_1F3E:
; Called/jumped from: $1F33
$1F3E  AD 5D 3D  LDA $3D5D               
$1F41  D0 03     BNE L_1F46              
$1F43  4C 02 1F  JMP L_1F02              

L_1F46:
; Called/jumped from: $1F29, $1F3B
$1F46  20 AB FF  JSR $FFAB               

L_1F49:
; Called/jumped from: $1EF4, $1EFF
$1F49  20 46 22  JSR L_2246              
$1F4C  AD 5D 3D  LDA $3D5D               
$1F4F  F0 03     BEQ L_1F54              
$1F51  4C 62 1F  JMP L_1F62              

L_1F54:
$1F54  AD 5C 3D  LDA $3D5C               
$1F57  C9 18     CMP #$18                
$1F59  B0 03     BCS L_1F5E              
$1F5B  4C 62 1F  JMP L_1F62              

L_1F5E:
$1F5E  20 68 1F  JSR L_1F68              
$1F61  60        RTS                     

L_1F62:
; Called/jumped from: $1F51, $1F5B
$1F62  A9 00     LDA #$00                
$1F64  8D D1 3D  STA $3DD1               

L_1F67:
; Called/jumped from: $1ED4
$1F67  60        RTS                     

L_1F68:
; Called/jumped from: $1F5E
$1F68  A9 00     LDA #$00                
$1F6A  8D D1 3D  STA $3DD1               
$1F6D  AD AE 3D  LDA $3DAE               
$1F70  C9 32     CMP #$32                
$1F72  F0 03     BEQ L_1F77              
$1F74  4C A6 20  JMP L_20A6              

L_1F77:
$1F77  AD AF 3D  LDA $3DAF               
$1F7A  C9 30     CMP #$30                
$1F7C  F0 03     BEQ L_1F81              
$1F7E  4C A6 20  JMP L_20A6              

L_1F81:
$1F81  AD B2 3D  LDA $3DB2               
$1F84  C9 2D     CMP #$2D                
$1F86  F0 03     BEQ L_1F8B              
$1F88  4C A6 20  JMP L_20A6              

L_1F8B:
$1F8B  AD B5 3D  LDA $3DB5               
$1F8E  C9 2D     CMP #$2D                
$1F90  F0 03     BEQ L_1F95              
$1F92  4C A6 20  JMP L_20A6              

L_1F95:
$1F95  AD B8 3D  LDA $3DB8               
$1F98  29 DF     AND #$DF                
$1F9A  C9 54     CMP #$54                
$1F9C  F0 03     BEQ L_1FA1              
$1F9E  4C A6 20  JMP L_20A6              

L_1FA1:
$1FA1  AD BB 3D  LDA $3DBB               
$1FA4  C9 3A     CMP #$3A                
$1FA6  F0 03     BEQ L_1FAB              
$1FA8  4C A6 20  JMP L_20A6              

L_1FAB:
$1FAB  AD BE 3D  LDA $3DBE               
$1FAE  C9 3A     CMP #$3A                
$1FB0  F0 03     BEQ L_1FB5              
$1FB2  4C A6 20  JMP L_20A6              

L_1FB5:
$1FB5  AD C1 3D  LDA $3DC1               
$1FB8  C9 20     CMP #$20                
$1FBA  F0 03     BEQ L_1FBF              
$1FBC  4C A6 20  JMP L_20A6              

L_1FBF:
$1FBF  AD C5 3D  LDA $3DC5               
$1FC2  C9 0D     CMP #$0D                
$1FC4  F0 03     BEQ L_1FC9              
$1FC6  4C A6 20  JMP L_20A6              

L_1FC9:
$1FC9  A0 02     LDY #$02                
$1FCB  20 A7 20  JSR L_20A7              
$1FCE  B0 03     BCS L_1FD3              
$1FD0  4C A6 20  JMP L_20A6              

L_1FD3:
$1FD3  8D DC 3D  STA $3DDC               
$1FD6  A0 05     LDY #$05                
$1FD8  20 A7 20  JSR L_20A7              
$1FDB  B0 03     BCS L_1FE0              
$1FDD  4C A6 20  JMP L_20A6              

L_1FE0:
$1FE0  C9 01     CMP #$01                
$1FE2  B0 03     BCS L_1FE7              
$1FE4  4C A6 20  JMP L_20A6              

L_1FE7:
$1FE7  C9 0D     CMP #$0D                
$1FE9  90 03     BCC L_1FEE              
$1FEB  4C A6 20  JMP L_20A6              

L_1FEE:
$1FEE  8D DD 3D  STA $3DDD               
$1FF1  A0 08     LDY #$08                
$1FF3  20 A7 20  JSR L_20A7              
$1FF6  B0 03     BCS L_1FFB              
$1FF8  4C A6 20  JMP L_20A6              

L_1FFB:
$1FFB  C9 01     CMP #$01                
$1FFD  B0 03     BCS L_2002              
$1FFF  4C A6 20  JMP L_20A6              

L_2002:
$2002  C9 20     CMP #$20                
$2004  90 03     BCC L_2009              
$2006  4C A6 20  JMP L_20A6              

L_2009:
$2009  8D DE 3D  STA $3DDE               
$200C  A0 0B     LDY #$0B                
$200E  20 A7 20  JSR L_20A7              
$2011  B0 03     BCS L_2016              
$2013  4C A6 20  JMP L_20A6              

L_2016:
$2016  C9 18     CMP #$18                
$2018  90 03     BCC L_201D              
$201A  4C A6 20  JMP L_20A6              

L_201D:
$201D  8D DF 3D  STA $3DDF               
$2020  A0 0E     LDY #$0E                
$2022  20 A7 20  JSR L_20A7              
$2025  B0 03     BCS L_202A              
$2027  4C A6 20  JMP L_20A6              

L_202A:
$202A  C9 3C     CMP #$3C                
$202C  90 03     BCC L_2031              
$202E  4C A6 20  JMP L_20A6              

L_2031:
$2031  8D E0 3D  STA $3DE0               
$2034  A0 11     LDY #$11                
$2036  20 A7 20  JSR L_20A7              
$2039  B0 03     BCS L_203E              
$203B  4C A6 20  JMP L_20A6              

L_203E:
$203E  C9 3C     CMP #$3C                
$2040  90 03     BCC L_2045              
$2042  4C A6 20  JMP L_20A6              

L_2045:
$2045  8D E1 3D  STA $3DE1               
$2048  A2 00     LDX #$00                

L_204A:
; Called/jumped from: $20A3
$204A  AD C2 3D  LDA $3DC2               
$204D  29 DF     AND #$DF                
$204F  DD 97 3C  CMP $3C97,X             
$2052  F0 03     BEQ L_2057              
$2054  4C 9A 20  JMP L_209A              

L_2057:
$2057  AD C3 3D  LDA $3DC3               
$205A  29 DF     AND #$DF                
$205C  DD 98 3C  CMP $3C98,X             
$205F  F0 03     BEQ L_2064              
$2061  4C 9A 20  JMP L_209A              

L_2064:
$2064  AD C4 3D  LDA $3DC4               
$2067  29 DF     AND #$DF                
$2069  DD 99 3C  CMP $3C99,X             
$206C  F0 03     BEQ L_2071              
$206E  4C 9A 20  JMP L_209A              

L_2071:
$2071  8A        TXA                     
$2072  8D 0E 40  STA $400E               
$2075  A9 00     LDA #$00                
$2077  8D 0F 40  STA $400F               

L_207A:
; Called/jumped from: $208B
$207A  AD 0E 40  LDA $400E               
$207D  D0 03     BNE L_2082              
$207F  4C 8E 20  JMP L_208E              

L_2082:
$2082  38        SEC                     
$2083  E9 03     SBC #$03                
$2085  8D 0E 40  STA $400E               
$2088  EE 0F 40  INC $400F               
$208B  4C 7A 20  JMP L_207A              

L_208E:
; Called/jumped from: $207F
$208E  AD 0F 40  LDA $400F               
$2091  8D DB 3D  STA $3DDB               
$2094  A9 01     LDA #$01                
$2096  8D D1 3D  STA $3DD1               
$2099  60        RTS                     

L_209A:
; Called/jumped from: $2054, $2061, $206E
$209A  8A        TXA                     
$209B  18        CLC                     
$209C  69 03     ADC #$03                
$209E  AA        TAX                     
$209F  E0 15     CPX #$15                
$20A1  B0 03     BCS L_20A6              
$20A3  4C 4A 20  JMP L_204A              

L_20A6:
; Called/jumped from: $1F74, $1F7E, $1F88, $1F92, $1F9E, $1FA8, $1FB2, $1FBC, $1FC6, $1FD0, $1FDD, $1FE4, $1FEB, $1FF8, $1FFF, $2006, $2013, $201A, $2027, $202E
$20A6  60        RTS                     

L_20A7:
; Called/jumped from: $1FCB, $1FD8, $1FF3, $200E, $2022, $2036
$20A7  B9 AE 3D  LDA $3DAE,Y             
$20AA  C9 30     CMP #$30                
$20AC  B0 03     BCS L_20B1              
$20AE  4C E9 20  JMP L_20E9              

L_20B1:
$20B1  C9 3A     CMP #$3A                
$20B3  90 03     BCC L_20B8              
$20B5  4C E9 20  JMP L_20E9              

L_20B8:
$20B8  38        SEC                     
$20B9  E9 30     SBC #$30                
$20BB  8D 0E 40  STA $400E               
$20BE  C8        INY                     
$20BF  B9 AE 3D  LDA $3DAE,Y             
$20C2  C9 30     CMP #$30                
$20C4  B0 03     BCS L_20C9              
$20C6  4C E9 20  JMP L_20E9              

L_20C9:
$20C9  C9 3A     CMP #$3A                
$20CB  90 03     BCC L_20D0              
$20CD  4C E9 20  JMP L_20E9              

L_20D0:
$20D0  38        SEC                     
$20D1  E9 30     SBC #$30                
$20D3  8D 0F 40  STA $400F               
$20D6  AD 0E 40  LDA $400E               
$20D9  0A        ASL A                   
$20DA  8D 0D 40  STA $400D               
$20DD  0A        ASL A                   
$20DE  0A        ASL A                   
$20DF  18        CLC                     
$20E0  6D 0D 40  ADC $400D               
$20E3  18        CLC                     
$20E4  6D 0F 40  ADC $400F               
$20E7  38        SEC                     
$20E8  60        RTS                     

L_20E9:
; Called/jumped from: $20AE, $20B5, $20C6, $20CD
$20E9  18        CLC                     
$20EA  60        RTS                     

L_20EB:
; Called/jumped from: $1A26
$20EB  A9 00     LDA #$00                
$20ED  8D D1 3D  STA $3DD1               
$20F0  20 14 22  JSR L_2214              
$20F3  AD D1 3D  LDA $3DD1               
$20F6  D0 03     BNE L_20FB              
$20F8  4C 6A 21  JMP L_216A              

L_20FB:
$20FB  A9 54     LDA #$54                
$20FD  20 A8 FF  JSR $FFA8               
$2100  A9 2D     LDA #$2D                
$2102  20 A8 FF  JSR $FFA8               
$2105  A9 57     LDA #$57                
$2107  20 A8 FF  JSR $FFA8               
$210A  A9 49     LDA #$49                
$210C  20 A8 FF  JSR $FFA8               
$210F  A9 32     LDA #$32                
$2111  20 A8 FF  JSR $FFA8               
$2114  A9 30     LDA #$30                
$2116  20 A8 FF  JSR $FFA8               
$2119  AD E9 3C  LDA $3CE9               
$211C  20 6B 21  JSR L_216B              
$211F  A9 2D     LDA #$2D                
$2121  20 A8 FF  JSR $FFA8               
$2124  AD EA 3C  LDA $3CEA               
$2127  20 6B 21  JSR L_216B              
$212A  A9 2D     LDA #$2D                
$212C  20 A8 FF  JSR $FFA8               
$212F  AD EB 3C  LDA $3CEB               
$2132  20 6B 21  JSR L_216B              
$2135  A9 54     LDA #$54                
$2137  20 A8 FF  JSR $FFA8               
$213A  AD EC 3C  LDA $3CEC               
$213D  20 6B 21  JSR L_216B              
$2140  A9 3A     LDA #$3A                
$2142  20 A8 FF  JSR $FFA8               
$2145  AD ED 3C  LDA $3CED               
$2148  20 6B 21  JSR L_216B              
$214B  A9 3A     LDA #$3A                
$214D  20 A8 FF  JSR $FFA8               
$2150  AD EE 3C  LDA $3CEE               
$2153  20 6B 21  JSR L_216B              
$2156  20 AE FF  JSR $FFAE               
$2159  20 46 22  JSR L_2246              
$215C  20 C1 1E  JSR L_1EC1              
$215F  AD D1 3D  LDA $3DD1               
$2162  D0 03     BNE L_2167              
$2164  4C 6A 21  JMP L_216A              

L_2167:
$2167  20 3C 25  JSR L_253C              

L_216A:
; Called/jumped from: $20F8, $2164
$216A  60        RTS                     

L_216B:
; Called/jumped from: $211C, $2127, $2132, $213D, $2148, $2153
$216B  8D 0E 40  STA $400E               
$216E  A9 00     LDA #$00                
$2170  8D 0F 40  STA $400F               

L_2173:
; Called/jumped from: $2186
$2173  AD 0E 40  LDA $400E               
$2176  C9 0A     CMP #$0A                
$2178  B0 03     BCS L_217D              
$217A  4C 89 21  JMP L_2189              

L_217D:
$217D  38        SEC                     
$217E  E9 0A     SBC #$0A                
$2180  8D 0E 40  STA $400E               
$2183  EE 0F 40  INC $400F               
$2186  4C 73 21  JMP L_2173              

L_2189:
; Called/jumped from: $217A
$2189  AD 0F 40  LDA $400F               
$218C  18        CLC                     
$218D  69 30     ADC #$30                
$218F  20 A8 FF  JSR $FFA8               
$2192  AD 0E 40  LDA $400E               
$2195  18        CLC                     
$2196  69 30     ADC #$30                
$2198  4C A8 FF  JMP $FFA8               

L_219B:
; Called/jumped from: $118A, $0DA6, $11E4
$219B  A9 00     LDA #$00                
$219D  8D D1 3D  STA $3DD1               
$21A0  8D D0 3D  STA $3DD0               
$21A3  A9 A0     LDA #$A0                
$21A5  8D EF 3D  STA $3DEF               
$21A8  A9 FE     LDA #$FE                
$21AA  8D F0 3D  STA $3DF0               
$21AD  A9 06     LDA #$06                
$21AF  8D F1 3D  STA $3DF1               
$21B2  20 98 22  JSR L_2298              
$21B5  AD D1 3D  LDA $3DD1               
$21B8  D0 03     BNE L_21BD              
$21BA  4C 13 22  JMP L_2213              

L_21BD:
$21BD  A2 00     LDX #$00                

L_21BF:
; Called/jumped from: $21CF
$21BF  BD F2 3D  LDA $3DF2,X             
$21C2  DD 69 3C  CMP $3C69,X             
$21C5  F0 03     BEQ L_21CA              
$21C7  4C D8 21  JMP L_21D8              

L_21CA:
$21CA  E8        INX                     
$21CB  E0 06     CPX #$06                
$21CD  F0 03     BEQ L_21D2              
$21CF  4C BF 21  JMP L_21BF              

L_21D2:
$21D2  A9 01     LDA #$01                
$21D4  8D D0 3D  STA $3DD0               
$21D7  60        RTS                     

L_21D8:
; Called/jumped from: $21C7
$21D8  A2 00     LDX #$00                

L_21DA:
; Called/jumped from: $21EA
$21DA  BD F2 3D  LDA $3DF2,X             
$21DD  DD 6F 3C  CMP $3C6F,X             
$21E0  F0 03     BEQ L_21E5              
$21E2  4C F3 21  JMP L_21F3              

L_21E5:
$21E5  E8        INX                     
$21E6  E0 06     CPX #$06                
$21E8  F0 03     BEQ L_21ED              
$21EA  4C DA 21  JMP L_21DA              

L_21ED:
$21ED  A9 02     LDA #$02                
$21EF  8D D0 3D  STA $3DD0               
$21F2  60        RTS                     

L_21F3:
; Called/jumped from: $21E2
$21F3  A2 00     LDX #$00                

L_21F5:
; Called/jumped from: $2205
$21F5  BD F2 3D  LDA $3DF2,X             
$21F8  DD 75 3C  CMP $3C75,X             
$21FB  F0 03     BEQ L_2200              
$21FD  4C 0E 22  JMP L_220E              

L_2200:
$2200  E8        INX                     
$2201  E0 06     CPX #$06                
$2203  F0 03     BEQ L_2208              
$2205  4C F5 21  JMP L_21F5              

L_2208:
$2208  A9 03     LDA #$03                
$220A  8D D0 3D  STA $3DD0               
$220D  60        RTS                     

L_220E:
; Called/jumped from: $21FD
$220E  A9 00     LDA #$00                
$2210  8D D0 3D  STA $3DD0               

L_2213:
; Called/jumped from: $21BA
$2213  60        RTS                     

L_2214:
; Called/jumped from: $20F0, $1ECC, $2314, $24D8, $229D, $1D7A
$2214  A9 00     LDA #$00                
$2216  85 90     STA $90                 
$2218  AD CE 3D  LDA $3DCE               
$221B  20 B1 FF  JSR $FFB1               
$221E  A5 90     LDA $90                 
$2220  29 80     AND #$80                
$2222  F0 03     BEQ L_2227              
$2224  4C 3E 22  JMP L_223E              

L_2227:
$2227  A9 FF     LDA #$FF                
$2229  20 93 FF  JSR $FF93               
$222C  A5 90     LDA $90                 
$222E  29 BF     AND #$BF                
$2230  F0 03     BEQ L_2235              
$2232  4C 3B 22  JMP L_223B              

L_2235:
$2235  A9 01     LDA #$01                
$2237  8D D1 3D  STA $3DD1               
$223A  60        RTS                     

L_223B:
; Called/jumped from: $2232
$223B  20 AE FF  JSR $FFAE               

L_223E:
; Called/jumped from: $2224
$223E  A9 00     LDA #$00                
$2240  85 90     STA $90                 
$2242  8D D1 3D  STA $3DD1               
$2245  60        RTS                     

L_2246:
; Called/jumped from: $2159, $1F49, $2391, $252A, $2305, $1DED, $22F4
$2246  A9 00     LDA #$00                
$2248  85 90     STA $90                 
$224A  AD CE 3D  LDA $3DCE               
$224D  20 B1 FF  JSR $FFB1               
$2250  A5 90     LDA $90                 
$2252  29 80     AND #$80                
$2254  F0 03     BEQ L_2259              
$2256  4C 61 22  JMP L_2261              

L_2259:
$2259  A9 EF     LDA #$EF                
$225B  20 93 FF  JSR $FF93               
$225E  20 AE FF  JSR $FFAE               

L_2261:
; Called/jumped from: $2256
$2261  A9 00     LDA #$00                
$2263  85 90     STA $90                 
$2265  60        RTS                     

L_2266:
; Called/jumped from: $1EF7, $233F, $22CC, $1D9B, $246A
$2266  A9 00     LDA #$00                
$2268  85 90     STA $90                 
$226A  AD CE 3D  LDA $3DCE               
$226D  20 B4 FF  JSR $FFB4               
$2270  A5 90     LDA $90                 
$2272  29 BF     AND #$BF                
$2274  F0 03     BEQ L_2279              
$2276  4C 90 22  JMP L_2290              

L_2279:
$2279  A9 6F     LDA #$6F                
$227B  20 96 FF  JSR $FF96               
$227E  A5 90     LDA $90                 
$2280  29 BF     AND #$BF                
$2282  F0 03     BEQ L_2287              
$2284  4C 8D 22  JMP L_228D              

L_2287:
$2287  A9 01     LDA #$01                
$2289  8D D1 3D  STA $3DD1               
$228C  60        RTS                     

L_228D:
; Called/jumped from: $2284
$228D  20 AB FF  JSR $FFAB               

L_2290:
; Called/jumped from: $2276
$2290  A9 00     LDA #$00                
$2292  85 90     STA $90                 
$2294  8D D1 3D  STA $3DD1               
$2297  60        RTS                     

L_2298:
; Called/jumped from: $21B2, $267C, $26C9
$2298  A9 00     LDA #$00                
$229A  8D D1 3D  STA $3DD1               
$229D  20 14 22  JSR L_2214              
$22A0  AD D1 3D  LDA $3DD1               
$22A3  D0 03     BNE L_22A8              
$22A5  4C 08 23  JMP L_2308              

L_22A8:
$22A8  A9 4D     LDA #$4D                
$22AA  20 A8 FF  JSR $FFA8               
$22AD  A9 2D     LDA #$2D                
$22AF  20 A8 FF  JSR $FFA8               
$22B2  A9 52     LDA #$52                
$22B4  20 A8 FF  JSR $FFA8               
$22B7  AD EF 3D  LDA $3DEF               
$22BA  20 A8 FF  JSR $FFA8               
$22BD  AD F0 3D  LDA $3DF0               
$22C0  20 A8 FF  JSR $FFA8               
$22C3  AD F1 3D  LDA $3DF1               
$22C6  20 A8 FF  JSR $FFA8               
$22C9  20 AE FF  JSR $FFAE               
$22CC  20 66 22  JSR L_2266              
$22CF  AD D1 3D  LDA $3DD1               
$22D2  D0 03     BNE L_22D7              
$22D4  4C 05 23  JMP L_2305              

L_22D7:
$22D7  A2 00     LDX #$00                

L_22D9:
; Called/jumped from: $22EE
$22D9  20 A5 FF  JSR $FFA5               
$22DC  9D F2 3D  STA $3DF2,X             
$22DF  A5 90     LDA $90                 
$22E1  29 BF     AND #$BF                
$22E3  F0 03     BEQ L_22E8              
$22E5  4C FD 22  JMP L_22FD              

L_22E8:
$22E8  E8        INX                     
$22E9  EC F1 3D  CPX $3DF1               
$22EC  B0 03     BCS L_22F1              
$22EE  4C D9 22  JMP L_22D9              

L_22F1:
$22F1  20 AB FF  JSR $FFAB               
$22F4  20 46 22  JSR L_2246              
$22F7  A9 01     LDA #$01                
$22F9  8D D1 3D  STA $3DD1               
$22FC  60        RTS                     

L_22FD:
; Called/jumped from: $22E5
$22FD  20 AB FF  JSR $FFAB               
$2300  A9 00     LDA #$00                
$2302  8D D1 3D  STA $3DD1               

L_2305:
; Called/jumped from: $22D4
$2305  20 46 22  JSR L_2246              

L_2308:
; Called/jumped from: $22A5
$2308  60        RTS                     

L_2309:
; Called/jumped from: $0E9B, $11A0, $19DE, $0DB9, $252D, $0DCD
$2309  A9 00     LDA #$00                
$230B  8D D1 3D  STA $3DD1               
$230E  8D EB 3D  STA $3DEB               
$2311  8D EC 3D  STA $3DEC               
$2314  20 14 22  JSR L_2214              
$2317  AD D1 3D  LDA $3DD1               
$231A  D0 03     BNE L_231F              
$231C  4C 16 24  JMP L_2416              

L_231F:
$231F  A9 54     LDA #$54                
$2321  20 A8 FF  JSR $FFA8               
$2324  A9 2D     LDA #$2D                
$2326  20 A8 FF  JSR $FFA8               
$2329  A9 52     LDA #$52                
$232B  20 A8 FF  JSR $FFA8               
$232E  A9 44     LDA #$44                
$2330  20 A8 FF  JSR $FFA8               
$2333  20 AE FF  JSR $FFAE               
$2336  A5 90     LDA $90                 
$2338  29 BF     AND #$BF                
$233A  F0 03     BEQ L_233F              
$233C  4C 91 23  JMP L_2391              

L_233F:
$233F  20 66 22  JSR L_2266              
$2342  AD D1 3D  LDA $3DD1               
$2345  D0 03     BNE L_234A              
$2347  4C 91 23  JMP L_2391              

L_234A:
; Called/jumped from: $238B
$234A  20 A5 FF  JSR $FFA5               
$234D  AE EB 3D  LDX $3DEB               
$2350  E0 09     CPX #$09                
$2352  90 03     BCC L_2357              
$2354  4C 5A 23  JMP L_235A              

L_2357:
$2357  9D E2 3D  STA $3DE2,X             

L_235A:
; Called/jumped from: $2354
$235A  EE EB 3D  INC $3DEB               
$235D  A5 90     LDA $90                 
$235F  29 BF     AND #$BF                
$2361  D0 03     BNE L_2366              
$2363  4C 6B 23  JMP L_236B              

L_2366:
$2366  A9 01     LDA #$01                
$2368  8D EC 3D  STA $3DEC               

L_236B:
; Called/jumped from: $2363
$236B  A5 90     LDA $90                 
$236D  29 40     AND #$40                
$236F  F0 03     BEQ L_2374              
$2371  4C 8E 23  JMP L_238E              

L_2374:
$2374  AD EB 3D  LDA $3DEB               
$2377  C9 50     CMP #$50                
$2379  B0 03     BCS L_237E              
$237B  4C 86 23  JMP L_2386              

L_237E:
$237E  A9 01     LDA #$01                
$2380  8D EC 3D  STA $3DEC               
$2383  4C 8E 23  JMP L_238E              

L_2386:
; Called/jumped from: $237B
$2386  AD EC 3D  LDA $3DEC               
$2389  D0 03     BNE L_238E              
$238B  4C 4A 23  JMP L_234A              

L_238E:
; Called/jumped from: $2371, $2383
$238E  20 AB FF  JSR $FFAB               

L_2391:
; Called/jumped from: $233C, $2347
$2391  20 46 22  JSR L_2246              
$2394  AD EC 3D  LDA $3DEC               
$2397  F0 03     BEQ L_239C              
$2399  4C 0E 24  JMP L_240E              

L_239C:
$239C  AD EB 3D  LDA $3DEB               
$239F  C9 09     CMP #$09                
$23A1  F0 03     BEQ L_23A6              
$23A3  4C 0E 24  JMP L_240E              

L_23A6:
$23A6  AD EA 3D  LDA $3DEA               
$23A9  C9 0D     CMP #$0D                
$23AB  F0 03     BEQ L_23B0              
$23AD  4C 0E 24  JMP L_240E              

L_23B0:
$23B0  AD E2 3D  LDA $3DE2               
$23B3  C9 07     CMP #$07                
$23B5  90 03     BCC L_23BA              
$23B7  4C 0E 24  JMP L_240E              

L_23BA:
$23BA  AD E3 3D  LDA $3DE3               
$23BD  C9 64     CMP #$64                
$23BF  90 03     BCC L_23C4              
$23C1  4C 0E 24  JMP L_240E              

L_23C4:
$23C4  AD E4 3D  LDA $3DE4               
$23C7  D0 03     BNE L_23CC              
$23C9  4C 0E 24  JMP L_240E              

L_23CC:
$23CC  C9 0D     CMP #$0D                
$23CE  90 03     BCC L_23D3              
$23D0  4C 0E 24  JMP L_240E              

L_23D3:
$23D3  AD E5 3D  LDA $3DE5               
$23D6  D0 03     BNE L_23DB              
$23D8  4C 0E 24  JMP L_240E              

L_23DB:
$23DB  C9 20     CMP #$20                
$23DD  90 03     BCC L_23E2              
$23DF  4C 0E 24  JMP L_240E              

L_23E2:
$23E2  AD E6 3D  LDA $3DE6               
$23E5  D0 03     BNE L_23EA              
$23E7  4C 0E 24  JMP L_240E              

L_23EA:
$23EA  C9 0D     CMP #$0D                
$23EC  90 03     BCC L_23F1              
$23EE  4C 0E 24  JMP L_240E              

L_23F1:
$23F1  AD E7 3D  LDA $3DE7               
$23F4  C9 3C     CMP #$3C                
$23F6  90 03     BCC L_23FB              
$23F8  4C 0E 24  JMP L_240E              

L_23FB:
$23FB  AD E8 3D  LDA $3DE8               
$23FE  C9 3C     CMP #$3C                
$2400  90 03     BCC L_2405              
$2402  4C 0E 24  JMP L_240E              

L_2405:
$2405  20 17 24  JSR L_2417              
$2408  A9 01     LDA #$01                
$240A  8D D1 3D  STA $3DD1               
$240D  60        RTS                     

L_240E:
; Called/jumped from: $2399, $23A3, $23AD, $23B7, $23C1, $23C9, $23D0, $23D8, $23DF, $23E7, $23EE, $23F8, $2402
$240E  A9 00     LDA #$00                
$2410  8D D1 3D  STA $3DD1               
$2413  20 6A 24  JSR L_246A              

L_2416:
; Called/jumped from: $231C
$2416  60        RTS                     

L_2417:
; Called/jumped from: $2405
$2417  AD E2 3D  LDA $3DE2               
$241A  8D DB 3D  STA $3DDB               
$241D  AD E3 3D  LDA $3DE3               
$2420  8D DC 3D  STA $3DDC               
$2423  AD E4 3D  LDA $3DE4               
$2426  8D DD 3D  STA $3DDD               
$2429  AD E5 3D  LDA $3DE5               
$242C  8D DE 3D  STA $3DDE               
$242F  AD E6 3D  LDA $3DE6               
$2432  8D DF 3D  STA $3DDF               
$2435  AD E7 3D  LDA $3DE7               
$2438  8D E0 3D  STA $3DE0               
$243B  AD E8 3D  LDA $3DE8               
$243E  8D E1 3D  STA $3DE1               
$2441  AD E9 3D  LDA $3DE9               
$2444  D0 03     BNE L_2449              
$2446  4C 5A 24  JMP L_245A              

L_2449:
$2449  AD DF 3D  LDA $3DDF               
$244C  C9 0C     CMP #$0C                
$244E  90 03     BCC L_2453              
$2450  4C 69 24  JMP L_2469              

L_2453:
$2453  18        CLC                     
$2454  69 0C     ADC #$0C                
$2456  8D DF 3D  STA $3DDF               
$2459  60        RTS                     

L_245A:
; Called/jumped from: $2446
$245A  AD DF 3D  LDA $3DDF               
$245D  C9 0C     CMP #$0C                
$245F  F0 03     BEQ L_2464              
$2461  4C 69 24  JMP L_2469              

L_2464:
$2464  A9 00     LDA #$00                
$2466  8D DF 3D  STA $3DDF               

L_2469:
; Called/jumped from: $2450, $2461
$2469  60        RTS                     

L_246A:
; Called/jumped from: $2413
$246A  20 66 22  JSR L_2266              
$246D  AD D1 3D  LDA $3DD1               
$2470  D0 03     BNE L_2475              
$2472  4C 9B 24  JMP L_249B              

L_2475:
$2475  A2 00     LDX #$00                

L_2477:
; Called/jumped from: $2491
$2477  20 A5 FF  JSR $FFA5               
$247A  E8        INX                     
$247B  A5 90     LDA $90                 
$247D  29 40     AND #$40                
$247F  F0 03     BEQ L_2484              
$2481  4C 94 24  JMP L_2494              

L_2484:
$2484  A5 90     LDA $90                 
$2486  29 BF     AND #$BF                
$2488  F0 03     BEQ L_248D              
$248A  4C 94 24  JMP L_2494              

L_248D:
$248D  E0 50     CPX #$50                
$248F  B0 03     BCS L_2494              
$2491  4C 77 24  JMP L_2477              

L_2494:
; Called/jumped from: $2481, $248A
$2494  20 AB FF  JSR $FFAB               
$2497  A9 00     LDA #$00                
$2499  85 90     STA $90                 

L_249B:
; Called/jumped from: $2472
$249B  A9 00     LDA #$00                
$249D  8D D1 3D  STA $3DD1               
$24A0  60        RTS                     

L_24A1:
; Called/jumped from: $1A1D
$24A1  AD EC 3C  LDA $3CEC               
$24A4  8D ED 3D  STA $3DED               
$24A7  A9 00     LDA #$00                
$24A9  8D EE 3D  STA $3DEE               
$24AC  AD EC 3C  LDA $3CEC               
$24AF  F0 03     BEQ L_24B4              
$24B1  4C B9 24  JMP L_24B9              

L_24B4:
$24B4  A9 0C     LDA #$0C                
$24B6  8D ED 3D  STA $3DED               

L_24B9:
; Called/jumped from: $24B1
$24B9  AD EC 3C  LDA $3CEC               
$24BC  C9 0C     CMP #$0C                
$24BE  B0 03     BCS L_24C3              
$24C0  4C C8 24  JMP L_24C8              

L_24C3:
$24C3  A9 01     LDA #$01                
$24C5  8D EE 3D  STA $3DEE               

L_24C8:
; Called/jumped from: $24C0
$24C8  AD EC 3C  LDA $3CEC               
$24CB  C9 0D     CMP #$0D                
$24CD  B0 03     BCS L_24D2              
$24CF  4C D8 24  JMP L_24D8              

L_24D2:
$24D2  38        SEC                     
$24D3  E9 0C     SBC #$0C                
$24D5  8D ED 3D  STA $3DED               

L_24D8:
; Called/jumped from: $24CF
$24D8  20 14 22  JSR L_2214              
$24DB  AD D1 3D  LDA $3DD1               
$24DE  D0 03     BNE L_24E3              
$24E0  4C 3B 25  JMP L_253B              

L_24E3:
$24E3  A9 54     LDA #$54                
$24E5  20 A8 FF  JSR $FFA8               
$24E8  A9 2D     LDA #$2D                
$24EA  20 A8 FF  JSR $FFA8               
$24ED  A9 57     LDA #$57                
$24EF  20 A8 FF  JSR $FFA8               
$24F2  A9 44     LDA #$44                
$24F4  20 A8 FF  JSR $FFA8               
$24F7  AD E8 3C  LDA $3CE8               
$24FA  20 A8 FF  JSR $FFA8               
$24FD  AD E9 3C  LDA $3CE9               
$2500  20 A8 FF  JSR $FFA8               
$2503  AD EA 3C  LDA $3CEA               
$2506  20 A8 FF  JSR $FFA8               
$2509  AD EB 3C  LDA $3CEB               
$250C  20 A8 FF  JSR $FFA8               
$250F  AD ED 3D  LDA $3DED               
$2512  20 A8 FF  JSR $FFA8               
$2515  AD ED 3C  LDA $3CED               
$2518  20 A8 FF  JSR $FFA8               
$251B  AD EE 3C  LDA $3CEE               
$251E  20 A8 FF  JSR $FFA8               
$2521  AD EE 3D  LDA $3DEE               
$2524  20 A8 FF  JSR $FFA8               
$2527  20 AE FF  JSR $FFAE               
$252A  20 46 22  JSR L_2246              
$252D  20 09 23  JSR L_2309              
$2530  AD D1 3D  LDA $3DD1               
$2533  D0 03     BNE L_2538              
$2535  4C 3B 25  JMP L_253B              

L_2538:
$2538  20 3C 25  JSR L_253C              

L_253B:
; Called/jumped from: $24E0, $2535
$253B  60        RTS                     

L_253C:
; Called/jumped from: $2167, $2B9D, $2538, $1B11
$253C  20 6B 25  JSR L_256B              
$253F  A9 00     LDA #$00                
$2541  8D 09 40  STA $4009               

L_2544:
; Called/jumped from: $255C
$2544  20 90 25  JSR L_2590              
$2547  AD D1 3D  LDA $3DD1               
$254A  F0 03     BEQ L_254F              
$254C  4C 65 25  JMP L_2565              

L_254F:
$254F  20 DD 25  JSR L_25DD              
$2552  EE 09 40  INC $4009               
$2555  AD 09 40  LDA $4009               
$2558  C9 04     CMP #$04                
$255A  B0 03     BCS L_255F              
$255C  4C 44 25  JMP L_2544              

L_255F:
$255F  A9 00     LDA #$00                
$2561  8D D1 3D  STA $3DD1               
$2564  60        RTS                     

L_2565:
; Called/jumped from: $254C
$2565  A9 01     LDA #$01                
$2567  8D D1 3D  STA $3DD1               
$256A  60        RTS                     

L_256B:
; Called/jumped from: $253C
$256B  AD E9 3C  LDA $3CE9               
$256E  8D 03 40  STA $4003               
$2571  AD EA 3C  LDA $3CEA               
$2574  8D 04 40  STA $4004               
$2577  AD EB 3C  LDA $3CEB               
$257A  8D 05 40  STA $4005               
$257D  AD EC 3C  LDA $3CEC               
$2580  8D 06 40  STA $4006               
$2583  AD ED 3C  LDA $3CED               
$2586  8D 07 40  STA $4007               
$2589  AD EE 3C  LDA $3CEE               
$258C  8D 08 40  STA $4008               
$258F  60        RTS                     

L_2590:
; Called/jumped from: $2544
$2590  A9 00     LDA #$00                
$2592  8D D1 3D  STA $3DD1               
$2595  AD DC 3D  LDA $3DDC               
$2598  CD 03 40  CMP $4003               
$259B  F0 03     BEQ L_25A0              
$259D  4C DC 25  JMP L_25DC              

L_25A0:
$25A0  AD DD 3D  LDA $3DDD               
$25A3  CD 04 40  CMP $4004               
$25A6  F0 03     BEQ L_25AB              
$25A8  4C DC 25  JMP L_25DC              

L_25AB:
$25AB  AD DE 3D  LDA $3DDE               
$25AE  CD 05 40  CMP $4005               
$25B1  F0 03     BEQ L_25B6              
$25B3  4C DC 25  JMP L_25DC              

L_25B6:
$25B6  AD DF 3D  LDA $3DDF               
$25B9  CD 06 40  CMP $4006               
$25BC  F0 03     BEQ L_25C1              
$25BE  4C DC 25  JMP L_25DC              

L_25C1:
$25C1  AD E0 3D  LDA $3DE0               
$25C4  CD 07 40  CMP $4007               
$25C7  F0 03     BEQ L_25CC              
$25C9  4C DC 25  JMP L_25DC              

L_25CC:
$25CC  AD E1 3D  LDA $3DE1               
$25CF  CD 08 40  CMP $4008               
$25D2  F0 03     BEQ L_25D7              
$25D4  4C DC 25  JMP L_25DC              

L_25D7:
$25D7  A9 01     LDA #$01                
$25D9  8D D1 3D  STA $3DD1               

L_25DC:
; Called/jumped from: $259D, $25A8, $25B3, $25BE, $25C9, $25D4
$25DC  60        RTS                     

L_25DD:
; Called/jumped from: $254F
$25DD  EE 08 40  INC $4008               
$25E0  AD 08 40  LDA $4008               
$25E3  C9 3C     CMP #$3C                
$25E5  B0 03     BCS L_25EA              
$25E7  4C 52 26  JMP L_2652              

L_25EA:
$25EA  A9 00     LDA #$00                
$25EC  8D 08 40  STA $4008               
$25EF  EE 07 40  INC $4007               
$25F2  AD 07 40  LDA $4007               
$25F5  C9 3C     CMP #$3C                
$25F7  B0 03     BCS L_25FC              
$25F9  4C 52 26  JMP L_2652              

L_25FC:
$25FC  A9 00     LDA #$00                
$25FE  8D 07 40  STA $4007               
$2601  EE 06 40  INC $4006               
$2604  AD 06 40  LDA $4006               
$2607  C9 18     CMP #$18                
$2609  B0 03     BCS L_260E              
$260B  4C 52 26  JMP L_2652              

L_260E:
$260E  A9 00     LDA #$00                
$2610  8D 06 40  STA $4006               
$2613  EE 05 40  INC $4005               
$2616  20 0E 0D  JSR L_0D0E              
$2619  AD 05 40  LDA $4005               
$261C  CD F6 3C  CMP $3CF6               
$261F  B0 03     BCS L_2624              
$2621  4C 52 26  JMP L_2652              

L_2624:
$2624  D0 03     BNE L_2629              
$2626  4C 52 26  JMP L_2652              

L_2629:
$2629  A9 01     LDA #$01                
$262B  8D 05 40  STA $4005               
$262E  EE 04 40  INC $4004               
$2631  AD 04 40  LDA $4004               
$2634  C9 0D     CMP #$0D                
$2636  B0 03     BCS L_263B              
$2638  4C 52 26  JMP L_2652              

L_263B:
$263B  A9 01     LDA #$01                
$263D  8D 04 40  STA $4004               
$2640  EE 03 40  INC $4003               
$2643  AD 03 40  LDA $4003               
$2646  C9 64     CMP #$64                
$2648  B0 03     BCS L_264D              
$264A  4C 52 26  JMP L_2652              

L_264D:
$264D  A9 00     LDA #$00                
$264F  8D 03 40  STA $4003               

L_2652:
; Called/jumped from: $25E7, $25F9, $260B, $2621, $2626, $2638, $264A
$2652  60        RTS                     

L_2653:
; Called/jumped from: $11B7
$2653  20 F9 26  JSR L_26F9              
$2656  AD D0 3D  LDA $3DD0               
$2659  C9 01     CMP #$01                
$265B  F0 03     BEQ L_2660              
$265D  4C 6D 26  JMP L_266D              

L_2660:
$2660  A9 19     LDA #$19                
$2662  8D EF 3D  STA $3DEF               
$2665  A9 E2     LDA #$E2                
$2667  8D F0 3D  STA $3DF0               
$266A  4C 77 26  JMP L_2677              

L_266D:
; Called/jumped from: $265D
$266D  A9 00     LDA #$00                
$266F  8D EF 3D  STA $3DEF               
$2672  A9 EE     LDA #$EE                
$2674  8D F0 3D  STA $3DF0               

L_2677:
; Called/jumped from: $266A
$2677  A9 14     LDA #$14                
$2679  8D F1 3D  STA $3DF1               
$267C  20 98 22  JSR L_2298              
$267F  AD D1 3D  LDA $3DD1               
$2682  D0 03     BNE L_2687              
$2684  4C 92 26  JMP L_2692              

L_2687:
$2687  20 29 27  JSR L_2729              
$268A  AD E3 3E  LDA $3EE3               
$268D  F0 03     BEQ L_2692              
$268F  4C F8 26  JMP L_26F8              

L_2692:
; Called/jumped from: $2684
$2692  AD D0 3D  LDA $3DD0               
$2695  C9 03     CMP #$03                
$2697  F0 03     BEQ L_269C              
$2699  4C F8 26  JMP L_26F8              

L_269C:
$269C  A9 00     LDA #$00                
$269E  8D EF 3D  STA $3DEF               
$26A1  A9 E0     LDA #$E0                
$26A3  8D F0 3D  STA $3DF0               
$26A6  A9 24     LDA #$24                
$26A8  8D E2 3E  STA $3EE2               

L_26AB:
; Called/jumped from: $26F5
$26AB  A9 F0     LDA #$F0                
$26AD  8D F1 3D  STA $3DF1               
$26B0  AD F0 3D  LDA $3DF0               
$26B3  C9 FF     CMP #$FF                
$26B5  F0 03     BEQ L_26BA              
$26B7  4C C9 26  JMP L_26C9              

L_26BA:
$26BA  AD EF 3D  LDA $3DEF               
$26BD  C9 B8     CMP #$B8                
$26BF  B0 03     BCS L_26C4              
$26C1  4C C9 26  JMP L_26C9              

L_26C4:
$26C4  A9 48     LDA #$48                
$26C6  8D F1 3D  STA $3DF1               

L_26C9:
; Called/jumped from: $26B7, $26C1
$26C9  20 98 22  JSR L_2298              
$26CC  AD D1 3D  LDA $3DD1               
$26CF  D0 03     BNE L_26D4              
$26D1  4C F8 26  JMP L_26F8              

L_26D4:
$26D4  20 29 27  JSR L_2729              
$26D7  AD E3 3E  LDA $3EE3               
$26DA  F0 03     BEQ L_26DF              
$26DC  4C F8 26  JMP L_26F8              

L_26DF:
$26DF  18        CLC                     
$26E0  AD EF 3D  LDA $3DEF               
$26E3  69 E8     ADC #$E8                
$26E5  8D EF 3D  STA $3DEF               
$26E8  AD F0 3D  LDA $3DF0               
$26EB  69 00     ADC #$00                
$26ED  8D F0 3D  STA $3DF0               
$26F0  CE E2 3E  DEC $3EE2               
$26F3  F0 03     BEQ L_26F8              
$26F5  4C AB 26  JMP L_26AB              

L_26F8:
; Called/jumped from: $268F, $2699, $26D1, $26DC
$26F8  60        RTS                     

L_26F9:
; Called/jumped from: $2653
$26F9  AE D7 3D  LDX $3DD7               
$26FC  BD C8 3C  LDA $3CC8,X             
$26FF  AA        TAX                     
$2700  A9 55     LDA #$55                
$2702  9D E5 3E  STA $3EE5,X             
$2705  A9 4E     LDA #$4E                
$2707  9D E6 3E  STA $3EE6,X             
$270A  A9 4B     LDA #$4B                
$270C  9D E7 3E  STA $3EE7,X             
$270F  A9 4E     LDA #$4E                
$2711  9D E8 3E  STA $3EE8,X             
$2714  A9 4F     LDA #$4F                
$2716  9D E9 3E  STA $3EE9,X             
$2719  A9 57     LDA #$57                
$271B  9D EA 3E  STA $3EEA,X             
$271E  A9 4E     LDA #$4E                
$2720  9D EB 3E  STA $3EEB,X             
$2723  A9 00     LDA #$00                
$2725  9D EC 3E  STA $3EEC,X             
$2728  60        RTS                     

L_2729:
; Called/jumped from: $2687, $26D4
$2729  A9 00     LDA #$00                
$272B  8D E3 3E  STA $3EE3               
$272E  A2 00     LDX #$00                

L_2730:
; Called/jumped from: $27AA
$2730  8A        TXA                     
$2731  18        CLC                     
$2732  69 08     ADC #$08                
$2734  CD F1 3D  CMP $3DF1               
$2737  90 03     BCC L_273C              
$2739  4C AD 27  JMP L_27AD              

L_273C:
$273C  BD F2 3D  LDA $3DF2,X             
$273F  C9 44     CMP #$44                
$2741  F0 03     BEQ L_2746              
$2743  4C A9 27  JMP L_27A9              

L_2746:
$2746  BD F3 3D  LDA $3DF3,X             
$2749  C9 4F     CMP #$4F                
$274B  F0 03     BEQ L_2750              
$274D  4C A9 27  JMP L_27A9              

L_2750:
$2750  BD F4 3D  LDA $3DF4,X             
$2753  C9 53     CMP #$53                
$2755  F0 03     BEQ L_275A              
$2757  4C A9 27  JMP L_27A9              

L_275A:
$275A  BD F5 3D  LDA $3DF5,X             
$275D  C9 20     CMP #$20                
$275F  F0 03     BEQ L_2764              
$2761  4C A9 27  JMP L_27A9              

L_2764:
$2764  BD F6 3D  LDA $3DF6,X             
$2767  C9 56     CMP #$56                
$2769  F0 03     BEQ L_276E              
$276B  4C A9 27  JMP L_27A9              

L_276E:
$276E  8E E4 3E  STX $3EE4               
$2771  AC D7 3D  LDY $3DD7               
$2774  B9 C8 3C  LDA $3CC8,Y             
$2777  A8        TAY                     
$2778  AE E4 3E  LDX $3EE4               
$277B  BD F6 3D  LDA $3DF6,X             
$277E  99 E5 3E  STA $3EE5,Y             
$2781  C8        INY                     
$2782  BD F7 3D  LDA $3DF7,X             
$2785  99 E5 3E  STA $3EE5,Y             
$2788  C8        INY                     
$2789  BD F8 3D  LDA $3DF8,X             
$278C  99 E5 3E  STA $3EE5,Y             
$278F  C8        INY                     
$2790  BD F9 3D  LDA $3DF9,X             
$2793  99 E5 3E  STA $3EE5,Y             
$2796  C8        INY                     
$2797  BD FA 3D  LDA $3DFA,X             
$279A  99 E5 3E  STA $3EE5,Y             
$279D  C8        INY                     
$279E  A9 00     LDA #$00                
$27A0  99 E5 3E  STA $3EE5,Y             
$27A3  A9 01     LDA #$01                
$27A5  8D E3 3E  STA $3EE3               
$27A8  60        RTS                     

L_27A9:
; Called/jumped from: $2743, $274D, $2757, $2761, $276B
$27A9  E8        INX                     
$27AA  4C 30 27  JMP L_2730              

L_27AD:
; Called/jumped from: $2739
$27AD  60        RTS                     

L_27AE:
; Called/jumped from: $2B4A, $299F
$27AE  AD CF 3D  LDA $3DCF               
$27B1  C9 02     CMP #$02                
$27B3  D0 03     BNE L_27B8              
$27B5  4C CB 27  JMP L_27CB              

L_27B8:
$27B8  A9 01     LDA #$01                
$27BA  85 FB     STA $FB                 
$27BC  A9 DC     LDA #$DC                
$27BE  85 FC     STA $FC                 
$27C0  A9 03     LDA #$03                
$27C2  85 FD     STA $FD                 
$27C4  A9 DC     LDA #$DC                
$27C6  85 FE     STA $FE                 
$27C8  4C DB 27  JMP L_27DB              

L_27CB:
; Called/jumped from: $27B5
$27CB  A9 00     LDA #$00                
$27CD  85 FB     STA $FB                 
$27CF  A9 DC     LDA #$DC                
$27D1  85 FC     STA $FC                 
$27D3  A9 02     LDA #$02                
$27D5  85 FD     STA $FD                 
$27D7  A9 DC     LDA #$DC                
$27D9  85 FE     STA $FE                 

L_27DB:
; Called/jumped from: $27C8
$27DB  A0 00     LDY #$00                
$27DD  B1 FB     LDA ($FB),Y             
$27DF  8D 10 40  STA $4010               
$27E2  29 F1     AND #$F1                
$27E4  8D 12 40  STA $4012               
$27E7  09 08     ORA #$08                
$27E9  8D 13 40  STA $4013               
$27EC  B1 FD     LDA ($FD),Y             
$27EE  8D 11 40  STA $4011               
$27F1  09 0E     ORA #$0E                
$27F3  8D 14 40  STA $4014               
$27F6  AD 11 40  LDA $4011               
$27F9  09 0A     ORA #$0A                
$27FB  29 FB     AND #$FB                
$27FD  8D 15 40  STA $4015               
$2800  AD 0E DC  LDA $DC0E               
$2803  8D 16 40  STA $4016               
$2806  29 FE     AND #$FE                
$2808  8D 0E DC  STA $DC0E               
$280B  AD 13 40  LDA $4013               
$280E  91 FB     STA ($FB),Y             
$2810  AD 14 40  LDA $4014               
$2813  91 FD     STA ($FD),Y             
$2815  60        RTS                     

L_2816:
; Called/jumped from: $29B0, $2B8F
$2816  A0 00     LDY #$00                
$2818  AD 13 40  LDA $4013               
$281B  91 FB     STA ($FB),Y             
$281D  AD 11 40  LDA $4011               
$2820  91 FD     STA ($FD),Y             
$2822  AD 10 40  LDA $4010               
$2825  91 FB     STA ($FB),Y             
$2827  AD 16 40  LDA $4016               
$282A  8D 0E DC  STA $DC0E               
$282D  60        RTS                     

L_282E:
; Called/jumped from: $2B50, $2B60, $2B66, $29A5, $2B8C, $284D, $2855, $285B, $287A, $2882, $2888, $28FA, $2900, $28A1, $28A9, $28B5
$282E  A0 00     LDY #$00                
$2830  91 FB     STA ($FB),Y             
$2832  60        RTS                     

L_2833:
; Called/jumped from: $28AF
$2833  A0 00     LDY #$00                
$2835  91 FD     STA ($FD),Y             
$2837  60        RTS                     

L_2838:
; Called/jumped from: $2B55, $2B5A, $2B6B, $2B79
$2838  8D 17 40  STA $4017               
$283B  A2 08     LDX #$08                

L_283D:
; Called/jumped from: $2861
$283D  4E 17 40  LSR $4017               
$2840  AD 12 40  LDA $4012               
$2843  B0 03     BCS L_2848              
$2845  4C 4A 28  JMP L_284A              

L_2848:
$2848  09 04     ORA #$04                

L_284A:
; Called/jumped from: $2845
$284A  8D 18 40  STA $4018               
$284D  20 2E 28  JSR L_282E              
$2850  AD 18 40  LDA $4018               
$2853  09 02     ORA #$02                
$2855  20 2E 28  JSR L_282E              
$2858  AD 18 40  LDA $4018               
$285B  20 2E 28  JSR L_282E              
$285E  CA        DEX                     
$285F  F0 03     BEQ L_2864              
$2861  4C 3D 28  JMP L_283D              

L_2864:
$2864  60        RTS                     

L_2865:
; Called/jumped from: $29AA
$2865  8D 17 40  STA $4017               
$2868  A2 07     LDX #$07                

L_286A:
; Called/jumped from: $288E
$286A  4E 17 40  LSR $4017               
$286D  AD 12 40  LDA $4012               
$2870  B0 03     BCS L_2875              
$2872  4C 77 28  JMP L_2877              

L_2875:
$2875  09 04     ORA #$04                

L_2877:
; Called/jumped from: $2872
$2877  8D 18 40  STA $4018               
$287A  20 2E 28  JSR L_282E              
$287D  AD 18 40  LDA $4018               
$2880  09 02     ORA #$02                
$2882  20 2E 28  JSR L_282E              
$2885  AD 18 40  LDA $4018               
$2888  20 2E 28  JSR L_282E              
$288B  CA        DEX                     
$288C  F0 03     BEQ L_2891              
$288E  4C 6A 28  JMP L_286A              

L_2891:
$2891  4E 17 40  LSR $4017               
$2894  AD 12 40  LDA $4012               
$2897  B0 03     BCS L_289C              
$2899  4C 9E 28  JMP L_289E              

L_289C:
$289C  09 04     ORA #$04                

L_289E:
; Called/jumped from: $2899
$289E  8D 18 40  STA $4018               
$28A1  20 2E 28  JSR L_282E              
$28A4  AD 18 40  LDA $4018               
$28A7  09 02     ORA #$02                
$28A9  20 2E 28  JSR L_282E              
$28AC  AD 15 40  LDA $4015               
$28AF  20 33 28  JSR L_2833              
$28B2  AD 12 40  LDA $4012               
$28B5  20 2E 28  JSR L_282E              
$28B8  60        RTS                     

L_28B9:
; Called/jumped from: $29AD
$28B9  A9 00     LDA #$00                
$28BB  8D 19 40  STA $4019               

L_28BE:
; Called/jumped from: $2926
$28BE  A9 00     LDA #$00                
$28C0  8D 1B 40  STA $401B               
$28C3  A9 01     LDA #$01                
$28C5  8D 1C 40  STA $401C               
$28C8  A9 00     LDA #$00                
$28CA  8D 1A 40  STA $401A               

L_28CD:
; Called/jumped from: $2910
$28CD  A0 00     LDY #$00                
$28CF  B1 FB     LDA ($FB),Y             
$28D1  29 04     AND #$04                
$28D3  D0 03     BNE L_28D8              
$28D5  4C E1 28  JMP L_28E1              

L_28D8:
$28D8  AD 1B 40  LDA $401B               
$28DB  0D 1C 40  ORA $401C               
$28DE  8D 1B 40  STA $401B               

L_28E1:
; Called/jumped from: $28D5
$28E1  AD 19 40  LDA $4019               
$28E4  C9 07     CMP #$07                
$28E6  F0 03     BEQ L_28EB              
$28E8  4C F5 28  JMP L_28F5              

L_28EB:
$28EB  AD 1A 40  LDA $401A               
$28EE  C9 07     CMP #$07                
$28F0  D0 03     BNE L_28F5              
$28F2  4C 03 29  JMP L_2903              

L_28F5:
; Called/jumped from: $28E8
$28F5  AD 12 40  LDA $4012               
$28F8  09 02     ORA #$02                
$28FA  20 2E 28  JSR L_282E              
$28FD  AD 12 40  LDA $4012               
$2900  20 2E 28  JSR L_282E              

L_2903:
; Called/jumped from: $28F2
$2903  0E 1C 40  ASL $401C               
$2906  EE 1A 40  INC $401A               
$2909  AD 1A 40  LDA $401A               
$290C  C9 08     CMP #$08                
$290E  B0 03     BCS L_2913              
$2910  4C CD 28  JMP L_28CD              

L_2913:
$2913  AE 19 40  LDX $4019               
$2916  AD 1B 40  LDA $401B               
$2919  9D 1D 40  STA $401D,X             
$291C  EE 19 40  INC $4019               
$291F  AD 19 40  LDA $4019               
$2922  C9 08     CMP #$08                
$2924  B0 03     BCS L_2929              
$2926  4C BE 28  JMP L_28BE              

L_2929:
$2929  60        RTS                     

L_292A:
; Called/jumped from: $29C1, $29E1, $2A0B, $2A30, $2A81, $2AA4, $2ADC
$292A  8D 0E 40  STA $400E               
$292D  29 0F     AND #$0F                
$292F  C9 0A     CMP #$0A                
$2931  90 03     BCC L_2936              
$2933  4C 4A 29  JMP L_294A              

L_2936:
$2936  AD 0E 40  LDA $400E               
$2939  4A        LSR A                   
$293A  4A        LSR A                   
$293B  4A        LSR A                   
$293C  4A        LSR A                   
$293D  C9 0A     CMP #$0A                
$293F  90 03     BCC L_2944              
$2941  4C 4A 29  JMP L_294A              

L_2944:
$2944  A9 01     LDA #$01                
$2946  8D D1 3D  STA $3DD1               
$2949  60        RTS                     

L_294A:
; Called/jumped from: $2933, $2941
$294A  A9 00     LDA #$00                
$294C  8D D1 3D  STA $3DD1               
$294F  60        RTS                     

L_2950:
; Called/jumped from: $29D1, $29EF, $2A1B, $2A40, $2A8F, $2AB2, $2AEA
$2950  8D 0E 40  STA $400E               
$2953  29 0F     AND #$0F                
$2955  8D 25 40  STA $4025               
$2958  AD 0E 40  LDA $400E               
$295B  4A        LSR A                   
$295C  4A        LSR A                   
$295D  4A        LSR A                   
$295E  4A        LSR A                   
$295F  8D 26 40  STA $4026               
$2962  0A        ASL A                   
$2963  8D 0F 40  STA $400F               
$2966  0A        ASL A                   
$2967  0A        ASL A                   
$2968  18        CLC                     
$2969  6D 0F 40  ADC $400F               
$296C  18        CLC                     
$296D  6D 25 40  ADC $4025               
$2970  60        RTS                     

L_2971:
; Called/jumped from: $2B09, $2B12, $2B1B, $2B24, $2B2D, $2B3F
$2971  8D 0E 40  STA $400E               
$2974  A9 00     LDA #$00                
$2976  8D 26 40  STA $4026               

L_2979:
; Called/jumped from: $298C
$2979  AD 0E 40  LDA $400E               
$297C  C9 0A     CMP #$0A                
$297E  B0 03     BCS L_2983              
$2980  4C 8F 29  JMP L_298F              

L_2983:
$2983  38        SEC                     
$2984  E9 0A     SBC #$0A                
$2986  8D 0E 40  STA $400E               
$2989  EE 26 40  INC $4026               
$298C  4C 79 29  JMP L_2979              

L_298F:
; Called/jumped from: $2980
$298F  AD 26 40  LDA $4026               
$2992  0A        ASL A                   
$2993  0A        ASL A                   
$2994  0A        ASL A                   
$2995  0A        ASL A                   
$2996  0D 0E 40  ORA $400E               
$2999  60        RTS                     

L_299A:
; Called/jumped from: $113F, $1163, $2B92, $19F3
$299A  A9 00     LDA #$00                
$299C  8D D1 3D  STA $3DD1               
$299F  20 AE 27  JSR L_27AE              
$29A2  AD 12 40  LDA $4012               
$29A5  20 2E 28  JSR L_282E              
$29A8  A9 BF     LDA #$BF                
$29AA  20 65 28  JSR L_2865              
$29AD  20 B9 28  JSR L_28B9              
$29B0  20 16 28  JSR L_2816              
$29B3  20 B7 29  JSR L_29B7              
$29B6  60        RTS                     

L_29B7:
; Called/jumped from: $29B3
$29B7  A9 00     LDA #$00                
$29B9  8D D1 3D  STA $3DD1               
$29BC  AD 1D 40  LDA $401D               
$29BF  29 7F     AND #$7F                
$29C1  20 2A 29  JSR L_292A              
$29C4  AD D1 3D  LDA $3DD1               
$29C7  D0 03     BNE L_29CC              
$29C9  4C 05 2B  JMP L_2B05              

L_29CC:
$29CC  AD 1D 40  LDA $401D               
$29CF  29 7F     AND #$7F                
$29D1  20 50 29  JSR L_2950              
$29D4  C9 3C     CMP #$3C                
$29D6  90 03     BCC L_29DB              
$29D8  4C 00 2B  JMP L_2B00              

L_29DB:
$29DB  8D E1 3D  STA $3DE1               
$29DE  AD 1E 40  LDA $401E               
$29E1  20 2A 29  JSR L_292A              
$29E4  AD D1 3D  LDA $3DD1               
$29E7  D0 03     BNE L_29EC              
$29E9  4C 05 2B  JMP L_2B05              

L_29EC:
$29EC  AD 1E 40  LDA $401E               
$29EF  20 50 29  JSR L_2950              
$29F2  C9 3C     CMP #$3C                
$29F4  90 03     BCC L_29F9              
$29F6  4C 00 2B  JMP L_2B00              

L_29F9:
$29F9  8D E0 3D  STA $3DE0               
$29FC  AD 1F 40  LDA $401F               
$29FF  29 80     AND #$80                
$2A01  F0 03     BEQ L_2A06              
$2A03  4C 2B 2A  JMP L_2A2B              

L_2A06:
$2A06  AD 1F 40  LDA $401F               
$2A09  29 3F     AND #$3F                
$2A0B  20 2A 29  JSR L_292A              
$2A0E  AD D1 3D  LDA $3DD1               
$2A11  D0 03     BNE L_2A16              
$2A13  4C 05 2B  JMP L_2B05              

L_2A16:
$2A16  AD 1F 40  LDA $401F               
$2A19  29 3F     AND #$3F                
$2A1B  20 50 29  JSR L_2950              
$2A1E  C9 18     CMP #$18                
$2A20  90 03     BCC L_2A25              
$2A22  4C 00 2B  JMP L_2B00              

L_2A25:
$2A25  8D DF 3D  STA $3DDF               
$2A28  4C 7E 2A  JMP L_2A7E              

L_2A2B:
; Called/jumped from: $2A03
$2A2B  AD 1F 40  LDA $401F               
$2A2E  29 1F     AND #$1F                
$2A30  20 2A 29  JSR L_292A              
$2A33  AD D1 3D  LDA $3DD1               
$2A36  D0 03     BNE L_2A3B              
$2A38  4C 05 2B  JMP L_2B05              

L_2A3B:
$2A3B  AD 1F 40  LDA $401F               
$2A3E  29 1F     AND #$1F                
$2A40  20 50 29  JSR L_2950              
$2A43  D0 03     BNE L_2A48              
$2A45  4C 00 2B  JMP L_2B00              

L_2A48:
$2A48  C9 0D     CMP #$0D                
$2A4A  90 03     BCC L_2A4F              
$2A4C  4C 00 2B  JMP L_2B00              

L_2A4F:
$2A4F  8D DF 3D  STA $3DDF               
$2A52  AD 1F 40  LDA $401F               
$2A55  29 20     AND #$20                
$2A57  D0 03     BNE L_2A5C              
$2A59  4C 6F 2A  JMP L_2A6F              

L_2A5C:
$2A5C  AD DF 3D  LDA $3DDF               
$2A5F  C9 0C     CMP #$0C                
$2A61  90 03     BCC L_2A66              
$2A63  4C 7E 2A  JMP L_2A7E              

L_2A66:
$2A66  18        CLC                     
$2A67  69 0C     ADC #$0C                
$2A69  8D DF 3D  STA $3DDF               
$2A6C  4C 7E 2A  JMP L_2A7E              

L_2A6F:
; Called/jumped from: $2A59
$2A6F  AD DF 3D  LDA $3DDF               
$2A72  C9 0C     CMP #$0C                
$2A74  F0 03     BEQ L_2A79              
$2A76  4C 7E 2A  JMP L_2A7E              

L_2A79:
$2A79  A9 00     LDA #$00                
$2A7B  8D DF 3D  STA $3DDF               

L_2A7E:
; Called/jumped from: $2A28, $2A63, $2A76, $2A6C
$2A7E  AD 20 40  LDA $4020               
$2A81  20 2A 29  JSR L_292A              
$2A84  AD D1 3D  LDA $3DD1               
$2A87  D0 03     BNE L_2A8C              
$2A89  4C 05 2B  JMP L_2B05              

L_2A8C:
$2A8C  AD 20 40  LDA $4020               
$2A8F  20 50 29  JSR L_2950              
$2A92  D0 03     BNE L_2A97              
$2A94  4C 00 2B  JMP L_2B00              

L_2A97:
$2A97  C9 20     CMP #$20                
$2A99  90 03     BCC L_2A9E              
$2A9B  4C 00 2B  JMP L_2B00              

L_2A9E:
$2A9E  8D DE 3D  STA $3DDE               
$2AA1  AD 21 40  LDA $4021               
$2AA4  20 2A 29  JSR L_292A              
$2AA7  AD D1 3D  LDA $3DD1               
$2AAA  D0 03     BNE L_2AAF              
$2AAC  4C 05 2B  JMP L_2B05              

L_2AAF:
$2AAF  AD 21 40  LDA $4021               
$2AB2  20 50 29  JSR L_2950              
$2AB5  D0 03     BNE L_2ABA              
$2AB7  4C 00 2B  JMP L_2B00              

L_2ABA:
$2ABA  C9 0D     CMP #$0D                
$2ABC  90 03     BCC L_2AC1              
$2ABE  4C 00 2B  JMP L_2B00              

L_2AC1:
$2AC1  8D DD 3D  STA $3DDD               
$2AC4  AD 22 40  LDA $4022               
$2AC7  D0 03     BNE L_2ACC              
$2AC9  4C 00 2B  JMP L_2B00              

L_2ACC:
$2ACC  C9 08     CMP #$08                
$2ACE  90 03     BCC L_2AD3              
$2AD0  4C 00 2B  JMP L_2B00              

L_2AD3:
$2AD3  38        SEC                     
$2AD4  E9 01     SBC #$01                
$2AD6  8D DB 3D  STA $3DDB               
$2AD9  AD 23 40  LDA $4023               
$2ADC  20 2A 29  JSR L_292A              
$2ADF  AD D1 3D  LDA $3DD1               
$2AE2  D0 03     BNE L_2AE7              
$2AE4  4C 05 2B  JMP L_2B05              

L_2AE7:
$2AE7  AD 23 40  LDA $4023               
$2AEA  20 50 29  JSR L_2950              
$2AED  8D DC 3D  STA $3DDC               
$2AF0  AD 24 40  LDA $4024               
$2AF3  29 7F     AND #$7F                
$2AF5  F0 03     BEQ L_2AFA              
$2AF7  4C 00 2B  JMP L_2B00              

L_2AFA:
$2AFA  A9 01     LDA #$01                
$2AFC  8D D1 3D  STA $3DD1               
$2AFF  60        RTS                     

L_2B00:
; Called/jumped from: $29D8, $29F6, $2A22, $2A45, $2A4C, $2A94, $2A9B, $2AB7, $2ABE, $2AC9, $2AD0, $2AF7
$2B00  A9 00     LDA #$00                
$2B02  8D D1 3D  STA $3DD1               

L_2B05:
; Called/jumped from: $29C9, $29E9, $2A13, $2A38, $2A89, $2AAC, $2AE4
$2B05  60        RTS                     

L_2B06:
; Called/jumped from: $1A32
$2B06  AD EE 3C  LDA $3CEE               
$2B09  20 71 29  JSR L_2971              
$2B0C  8D 1D 40  STA $401D               
$2B0F  AD ED 3C  LDA $3CED               
$2B12  20 71 29  JSR L_2971              
$2B15  8D 1E 40  STA $401E               
$2B18  AD EC 3C  LDA $3CEC               
$2B1B  20 71 29  JSR L_2971              
$2B1E  8D 1F 40  STA $401F               
$2B21  AD EB 3C  LDA $3CEB               
$2B24  20 71 29  JSR L_2971              
$2B27  8D 20 40  STA $4020               
$2B2A  AD EA 3C  LDA $3CEA               
$2B2D  20 71 29  JSR L_2971              
$2B30  8D 21 40  STA $4021               
$2B33  AD E8 3C  LDA $3CE8               
$2B36  18        CLC                     
$2B37  69 01     ADC #$01                
$2B39  8D 22 40  STA $4022               
$2B3C  AD E9 3C  LDA $3CE9               
$2B3F  20 71 29  JSR L_2971              
$2B42  8D 23 40  STA $4023               
$2B45  A9 80     LDA #$80                
$2B47  8D 24 40  STA $4024               
$2B4A  20 AE 27  JSR L_27AE              
$2B4D  AD 12 40  LDA $4012               
$2B50  20 2E 28  JSR L_282E              
$2B53  A9 8E     LDA #$8E                
$2B55  20 38 28  JSR L_2838              
$2B58  A9 00     LDA #$00                
$2B5A  20 38 28  JSR L_2838              
$2B5D  AD 13 40  LDA $4013               
$2B60  20 2E 28  JSR L_282E              
$2B63  AD 12 40  LDA $4012               
$2B66  20 2E 28  JSR L_282E              
$2B69  A9 BE     LDA #$BE                
$2B6B  20 38 28  JSR L_2838              
$2B6E  A9 00     LDA #$00                
$2B70  8D 19 40  STA $4019               

L_2B73:
; Called/jumped from: $2B86
$2B73  AE 19 40  LDX $4019               
$2B76  BD 1D 40  LDA $401D,X             
$2B79  20 38 28  JSR L_2838              
$2B7C  EE 19 40  INC $4019               
$2B7F  AD 19 40  LDA $4019               
$2B82  C9 08     CMP #$08                
$2B84  B0 03     BCS L_2B89              
$2B86  4C 73 2B  JMP L_2B73              

L_2B89:
$2B89  AD 13 40  LDA $4013               
$2B8C  20 2E 28  JSR L_282E              
$2B8F  20 16 28  JSR L_2816              
$2B92  20 9A 29  JSR L_299A              
$2B95  AD D1 3D  LDA $3DD1               
$2B98  D0 03     BNE L_2B9D              
$2B9A  4C A0 2B  JMP L_2BA0              

L_2B9D:
$2B9D  20 3C 25  JSR L_253C              

L_2BA0:
; Called/jumped from: $2B9A
$2BA0  60        RTS                     

SET_DATETIME_ENTRY:
; Entry to SET DATE AND TIME. Copies the running reference date/time into editable fields, draws the editor, and enters the key loop.
; Called/jumped from: $0FFD
$2BA1  20 20 2C  JSR L_2C20              

L_2BA4:
; Called/jumped from: $2C19
$2BA4  20 CE 2C  JSR L_2CCE              
$2BA7  A9 01     LDA #$01                
$2BA9  8D 2F 40  STA $402F               

L_2BAC:
; Called/jumped from: $2BDE, $2BE9, $2BF6
$2BAC  20 B9 2E  JSR L_2EB9              

SET_DATETIME_KEY_LOOP:
; GETIN-driven editor loop. Dispatches T, +, -, RETURN, and X. Existing C64 repeat behavior for + and - is retained.
; Called/jumped from: $2BB4, $529E
$2BAF  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$2BB2  D0 03     BNE L_2BB7              
$2BB4  4C AF 2B  JMP SET_DATETIME_KEY_LOOP

L_2BB7:
$2BB7  C9 54     CMP #$54                
$2BB9  D0 03     BNE L_2BBE              
$2BBB  4C 1C 2C  JMP L_2C1C              

L_2BBE:
$2BBE  C9 2B     CMP #$2B                
$2BC0  D0 03     BNE L_2BC5              
$2BC2  4C D6 2B  JMP L_2BD6              

L_2BC5:
$2BC5  C9 2D     CMP #$2D                
$2BC7  D0 03     BNE L_2BCC              
$2BC9  4C E1 2B  JMP L_2BE1              

L_2BCC:
$2BCC  C9 0D     CMP #$0D                
$2BCE  D0 03     BNE L_2BD3              
$2BD0  4C EC 2B  JMP L_2BEC              

L_2BD3:
$2BD3  4C 9A 52  JMP L_529A              

L_2BD6:
; Called/jumped from: $2BC2
$2BD6  A9 01     LDA #$01                
$2BD8  8D 30 40  STA $4030               
$2BDB  20 DD 2F  JSR SET_DATETIME_ADJUST_FIELD
$2BDE  4C AC 2B  JMP L_2BAC              

L_2BE1:
; Called/jumped from: $2BC9
$2BE1  A9 FF     LDA #$FF                
$2BE3  8D 30 40  STA $4030               
$2BE6  20 DD 2F  JSR SET_DATETIME_ADJUST_FIELD
$2BE9  4C AC 2B  JMP L_2BAC              

L_2BEC:
; Called/jumped from: $2BD0
$2BEC  EE 2F 40  INC $402F               
$2BEF  AD 2F 40  LDA $402F               
$2BF2  C9 09     CMP #$09                
$2BF4  B0 03     BCS L_2BF9              
$2BF6  4C AC 2B  JMP L_2BAC              

L_2BF9:
$2BF9  20 1F 31  JSR L_311F              

L_2BFC:
; Called/jumped from: $2C01, $2C0F
$2BFC  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$2BFF  D0 03     BNE L_2C04              
$2C01  4C FC 2B  JMP L_2BFC              

L_2C04:
$2C04  C9 20     CMP #$20                
$2C06  D0 03     BNE L_2C0B              
$2C08  4C 16 2C  JMP L_2C16              

L_2C0B:
$2C0B  C9 0D     CMP #$0D                
$2C0D  F0 03     BEQ L_2C12              
$2C0F  4C FC 2B  JMP L_2BFC              

L_2C12:
$2C12  20 74 2C  JSR L_2C74              
$2C15  60        RTS                     

L_2C16:
; Called/jumped from: $2C08
$2C16  20 20 2C  JSR L_2C20              
$2C19  4C A4 2B  JMP L_2BA4              

L_2C1C:
; Called/jumped from: $2BBB
$2C1C  20 46 31  JSR L_3146              
$2C1F  60        RTS                     

L_2C20:
; Called/jumped from: $2BA1, $2C16
$2C20  AD E8 3C  LDA $3CE8               
$2C23  8D 27 40  STA $4027               
$2C26  AD E9 3C  LDA $3CE9               
$2C29  8D 28 40  STA $4028               
$2C2C  AD EA 3C  LDA $3CEA               
$2C2F  8D 29 40  STA $4029               
$2C32  AD EB 3C  LDA $3CEB               
$2C35  8D 2A 40  STA $402A               
$2C38  AD ED 3C  LDA $3CED               
$2C3B  8D 2C 40  STA $402C               
$2C3E  AD EE 3C  LDA $3CEE               
$2C41  8D 2D 40  STA $402D               
$2C44  A9 00     LDA #$00                
$2C46  8D 2E 40  STA $402E               
$2C49  AD EC 3C  LDA $3CEC               
$2C4C  F0 03     BEQ L_2C51              
$2C4E  4C 57 2C  JMP L_2C57              

L_2C51:
$2C51  A9 0C     LDA #$0C                
$2C53  8D 2B 40  STA $402B               
$2C56  60        RTS                     

L_2C57:
; Called/jumped from: $2C4E
$2C57  C9 0C     CMP #$0C                
$2C59  B0 03     BCS L_2C5E              
$2C5B  4C 63 2C  JMP L_2C63              

L_2C5E:
$2C5E  A9 01     LDA #$01                
$2C60  8D 2E 40  STA $402E               

L_2C63:
; Called/jumped from: $2C5B
$2C63  AD EC 3C  LDA $3CEC               
$2C66  C9 0D     CMP #$0D                
$2C68  B0 03     BCS L_2C6D              
$2C6A  4C 70 2C  JMP L_2C70              

L_2C6D:
$2C6D  38        SEC                     
$2C6E  E9 0C     SBC #$0C                

L_2C70:
; Called/jumped from: $2C6A
$2C70  8D 2B 40  STA $402B               
$2C73  60        RTS                     

L_2C74:
; Called/jumped from: $31E3, $2C12
$2C74  AD 27 40  LDA $4027               
$2C77  8D E8 3C  STA $3CE8               
$2C7A  AD 28 40  LDA $4028               
$2C7D  8D E9 3C  STA $3CE9               
$2C80  AD 29 40  LDA $4029               
$2C83  8D EA 3C  STA $3CEA               
$2C86  AD 2A 40  LDA $402A               
$2C89  8D EB 3C  STA $3CEB               
$2C8C  AD 2C 40  LDA $402C               
$2C8F  8D ED 3C  STA $3CED               
$2C92  AD 2D 40  LDA $402D               
$2C95  8D EE 3C  STA $3CEE               
$2C98  AD 2B 40  LDA $402B               
$2C9B  8D EC 3C  STA $3CEC               
$2C9E  AD 2E 40  LDA $402E               
$2CA1  D0 03     BNE L_2CA6              
$2CA3  4C B9 2C  JMP L_2CB9              

L_2CA6:
$2CA6  AD EC 3C  LDA $3CEC               
$2CA9  C9 0C     CMP #$0C                
$2CAB  90 03     BCC L_2CB0              
$2CAD  4C C8 2C  JMP L_2CC8              

L_2CB0:
$2CB0  18        CLC                     
$2CB1  69 0C     ADC #$0C                
$2CB3  8D EC 3C  STA $3CEC               
$2CB6  4C C8 2C  JMP L_2CC8              

L_2CB9:
; Called/jumped from: $2CA3
$2CB9  AD EC 3C  LDA $3CEC               
$2CBC  C9 0C     CMP #$0C                
$2CBE  F0 03     BEQ L_2CC3              
$2CC0  4C C8 2C  JMP L_2CC8              

L_2CC3:
$2CC3  A9 00     LDA #$00                
$2CC5  8D EC 3C  STA $3CEC               

L_2CC8:
; Called/jumped from: $2CAD, $2CC0, $2CB6
$2CC8  A9 01     LDA #$01                
$2CCA  8D 33 3D  STA $3D33               
$2CCD  60        RTS                     

L_2CCE:
; Called/jumped from: $2BA4
$2CCE  A2 67     LDX #$67                
$2CD0  A0 37     LDY #$37                
$2CD2  A9 11     LDA #$11                
$2CD4  20 ED 08  JSR L_08ED              
$2CD7  A2 08     LDX #$08                
$2CD9  A0 02     LDY #$02                
$2CDB  20 73 08  JSR SET_CURSOR          
$2CDE  A9 1E     LDA #$1E                
$2CE0  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2CE3  A9 D5     LDA #$D5                
$2CE5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2CE8  A2 22     LDX #$22                

L_2CEA:
; Called/jumped from: $2CF2
$2CEA  A9 C0     LDA #$C0                
$2CEC  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2CEF  CA        DEX                     
$2CF0  F0 03     BEQ L_2CF5              
$2CF2  4C EA 2C  JMP L_2CEA              

L_2CF5:
$2CF5  A9 C9     LDA #$C9                
$2CF7  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2CFA  A2 09     LDX #$09                
$2CFC  A0 02     LDY #$02                
$2CFE  20 73 08  JSR SET_CURSOR          
$2D01  20 A1 2E  JSR L_2EA1              
$2D04  A2 0A     LDX #$0A                
$2D06  A0 02     LDY #$02                
$2D08  20 73 08  JSR SET_CURSOR          
$2D0B  A9 DD     LDA #$DD                
$2D0D  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D10  A2 08     LDX #$08                

L_2D12:
; Called/jumped from: $2D1A
$2D12  A9 20     LDA #$20                
$2D14  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D17  CA        DEX                     
$2D18  F0 03     BEQ L_2D1D              
$2D1A  4C 12 2D  JMP L_2D12              

L_2D1D:
$2D1D  A9 9B     LDA #$9B                
$2D1F  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D22  A2 87     LDX #$87                
$2D24  A0 3B     LDY #$3B                
$2D26  20 91 08  JSR PRINT_ZSTRING_XY    
$2D29  A9 1E     LDA #$1E                
$2D2B  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D2E  A2 06     LDX #$06                

L_2D30:
; Called/jumped from: $2D38
$2D30  A9 20     LDA #$20                
$2D32  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D35  CA        DEX                     
$2D36  F0 03     BEQ L_2D3B              
$2D38  4C 30 2D  JMP L_2D30              

L_2D3B:
$2D3B  A9 DD     LDA #$DD                
$2D3D  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D40  A2 0B     LDX #$0B                
$2D42  A0 02     LDY #$02                
$2D44  20 73 08  JSR SET_CURSOR          
$2D47  A9 DD     LDA #$DD                
$2D49  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D4C  A9 20     LDA #$20                
$2D4E  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D51  A9 20     LDA #$20                
$2D53  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D56  A9 D5     LDA #$D5                
$2D58  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D5B  A2 0D     LDX #$0D                

L_2D5D:
; Called/jumped from: $2D65
$2D5D  A9 C0     LDA #$C0                
$2D5F  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D62  CA        DEX                     
$2D63  F0 03     BEQ L_2D68              
$2D65  4C 5D 2D  JMP L_2D5D              

L_2D68:
$2D68  A9 C9     LDA #$C9                
$2D6A  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D6D  A9 20     LDA #$20                
$2D6F  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D72  A9 20     LDA #$20                
$2D74  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D77  A9 D5     LDA #$D5                
$2D79  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D7C  A2 0B     LDX #$0B                

L_2D7E:
; Called/jumped from: $2D86
$2D7E  A9 C0     LDA #$C0                
$2D80  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D83  CA        DEX                     
$2D84  F0 03     BEQ L_2D89              
$2D86  4C 7E 2D  JMP L_2D7E              

L_2D89:
$2D89  A9 C9     LDA #$C9                
$2D8B  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D8E  A9 20     LDA #$20                
$2D90  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D93  A9 20     LDA #$20                
$2D95  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D98  A9 DD     LDA #$DD                
$2D9A  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2D9D  A2 0C     LDX #$0C                
$2D9F  A0 02     LDY #$02                
$2DA1  20 73 08  JSR SET_CURSOR          
$2DA4  A9 DD     LDA #$DD                
$2DA6  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DA9  A9 20     LDA #$20                
$2DAB  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DAE  A9 20     LDA #$20                
$2DB0  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DB3  A9 DD     LDA #$DD                
$2DB5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DB8  A2 0D     LDX #$0D                

L_2DBA:
; Called/jumped from: $2DC2
$2DBA  A9 20     LDA #$20                
$2DBC  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DBF  CA        DEX                     
$2DC0  F0 03     BEQ L_2DC5              
$2DC2  4C BA 2D  JMP L_2DBA              

L_2DC5:
$2DC5  A9 DD     LDA #$DD                
$2DC7  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DCA  A9 20     LDA #$20                
$2DCC  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DCF  A9 20     LDA #$20                
$2DD1  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DD4  A9 DD     LDA #$DD                
$2DD6  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DD9  A2 0B     LDX #$0B                

L_2DDB:
; Called/jumped from: $2DE3
$2DDB  A9 20     LDA #$20                
$2DDD  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DE0  CA        DEX                     
$2DE1  F0 03     BEQ L_2DE6              
$2DE3  4C DB 2D  JMP L_2DDB              

L_2DE6:
$2DE6  A9 DD     LDA #$DD                
$2DE8  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DEB  A9 20     LDA #$20                
$2DED  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DF0  A9 20     LDA #$20                
$2DF2  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DF5  A9 DD     LDA #$DD                
$2DF7  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2DFA  A2 0D     LDX #$0D                
$2DFC  A0 02     LDY #$02                
$2DFE  20 73 08  JSR SET_CURSOR          
$2E01  A9 DD     LDA #$DD                
$2E03  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E06  A9 20     LDA #$20                
$2E08  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E0B  A9 20     LDA #$20                
$2E0D  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E10  A9 CA     LDA #$CA                
$2E12  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E15  A2 0D     LDX #$0D                

L_2E17:
; Called/jumped from: $2E1F
$2E17  A9 C0     LDA #$C0                
$2E19  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E1C  CA        DEX                     
$2E1D  F0 03     BEQ L_2E22              
$2E1F  4C 17 2E  JMP L_2E17              

L_2E22:
$2E22  A9 CB     LDA #$CB                
$2E24  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E27  A9 20     LDA #$20                
$2E29  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E2C  A9 20     LDA #$20                
$2E2E  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E31  A9 CA     LDA #$CA                
$2E33  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E36  A2 0B     LDX #$0B                

L_2E38:
; Called/jumped from: $2E40
$2E38  A9 C0     LDA #$C0                
$2E3A  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E3D  CA        DEX                     
$2E3E  F0 03     BEQ L_2E43              
$2E40  4C 38 2E  JMP L_2E38              

L_2E43:
$2E43  A9 CB     LDA #$CB                
$2E45  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E48  A9 20     LDA #$20                
$2E4A  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E4D  A9 20     LDA #$20                
$2E4F  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E52  A9 DD     LDA #$DD                
$2E54  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E57  A2 0E     LDX #$0E                
$2E59  A0 02     LDY #$02                
$2E5B  20 73 08  JSR SET_CURSOR          
$2E5E  20 A1 2E  JSR L_2EA1              
$2E61  A2 0F     LDX #$0F                
$2E63  A0 02     LDY #$02                
$2E65  20 73 08  JSR SET_CURSOR          
$2E68  A9 CA     LDA #$CA                
$2E6A  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E6D  A2 22     LDX #$22                

L_2E6F:
; Called/jumped from: $2E77
$2E6F  A9 C0     LDA #$C0                
$2E71  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E74  CA        DEX                     
$2E75  F0 03     BEQ L_2E7A              
$2E77  4C 6F 2E  JMP L_2E6F              

L_2E7A:
$2E7A  A9 CB     LDA #$CB                
$2E7C  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E7F  A2 12     LDX #$12                
$2E81  A0 08     LDY #$08                
$2E83  20 73 08  JSR SET_CURSOR          
$2E86  A9 05     LDA #$05                
$2E88  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2E8B  A2 9C     LDX #$9C                
$2E8D  A0 3B     LDY #$3B                
$2E8F  20 91 08  JSR PRINT_ZSTRING_XY    
$2E92  A2 13     LDX #$13                
$2E94  A0 03     LDY #$03                
$2E96  20 73 08  JSR SET_CURSOR          
$2E99  A2 B5     LDX #$B5                
$2E9B  A0 3B     LDY #$3B                
$2E9D  20 88 52  JSR L_5288              
$2EA0  60        RTS                     

L_2EA1:
; Called/jumped from: $2D01, $2E5E
$2EA1  A9 DD     LDA #$DD                
$2EA3  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2EA6  A2 22     LDX #$22                

L_2EA8:
; Called/jumped from: $2EB0
$2EA8  A9 20     LDA #$20                
$2EAA  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2EAD  CA        DEX                     
$2EAE  F0 03     BEQ L_2EB3              
$2EB0  4C A8 2E  JMP L_2EA8              

L_2EB3:
$2EB3  A9 DD     LDA #$DD                
$2EB5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$2EB8  60        RTS                     

L_2EB9:
; Called/jumped from: $2BAC
$2EB9  20 C8 2E  JSR L_2EC8              
$2EBC  AD 2F 40  LDA $402F               
$2EBF  D0 03     BNE L_2EC4              
$2EC1  4C C7 2E  JMP L_2EC7              

L_2EC4:
$2EC4  20 C4 2F  JSR L_2FC4              

L_2EC7:
; Called/jumped from: $2EC1
$2EC7  60        RTS                     

L_2EC8:
; Called/jumped from: $2EB9, $3153, $323E, $352A
$2EC8  AD 27 40  LDA $4027               
$2ECB  0A        ASL A                   
$2ECC  0A        ASL A                   
$2ECD  AA        TAX                     
$2ECE  A0 00     LDY #$00                

L_2ED0:
; Called/jumped from: $2EE4
$2ED0  BD 7B 3C  LDA $3C7B,X             
$2ED3  20 7A 0A  JSR L_0A7A              
$2ED6  99 E6 05  STA $05E6,Y             
$2ED9  A9 01     LDA #$01                
$2EDB  99 E6 D9  STA $D9E6,Y             
$2EDE  E8        INX                     
$2EDF  C8        INY                     
$2EE0  C0 03     CPY #$03                
$2EE2  F0 03     BEQ L_2EE7              
$2EE4  4C D0 2E  JMP L_2ED0              

L_2EE7:
$2EE7  A9 2E     LDA #$2E                
$2EE9  8D E9 05  STA $05E9               
$2EEC  A9 01     LDA #$01                
$2EEE  8D E9 D9  STA $D9E9               
$2EF1  AD 29 40  LDA $4029               
$2EF4  A2 0B     LDX #$0B                
$2EF6  20 71 2F  JSR L_2F71              
$2EF9  A9 2F     LDA #$2F                
$2EFB  8D ED 05  STA $05ED               
$2EFE  A9 01     LDA #$01                
$2F00  8D ED D9  STA $D9ED               
$2F03  AD 2A 40  LDA $402A               
$2F06  A2 0E     LDX #$0E                
$2F08  20 71 2F  JSR L_2F71              
$2F0B  A9 2F     LDA #$2F                
$2F0D  8D F0 05  STA $05F0               
$2F10  A9 01     LDA #$01                
$2F12  8D F0 D9  STA $D9F0               
$2F15  AD 28 40  LDA $4028               
$2F18  A2 11     LDX #$11                
$2F1A  20 71 2F  JSR L_2F71              
$2F1D  AD 2B 40  LDA $402B               
$2F20  A2 17     LDX #$17                
$2F22  20 71 2F  JSR L_2F71              
$2F25  A9 3A     LDA #$3A                
$2F27  8D F9 05  STA $05F9               
$2F2A  A9 01     LDA #$01                
$2F2C  8D F9 D9  STA $D9F9               
$2F2F  AD 2C 40  LDA $402C               
$2F32  A2 1A     LDX #$1A                
$2F34  20 71 2F  JSR L_2F71              
$2F37  A9 3A     LDA #$3A                
$2F39  8D FC 05  STA $05FC               
$2F3C  A9 01     LDA #$01                
$2F3E  8D FC D9  STA $D9FC               
$2F41  AD 2D 40  LDA $402D               
$2F44  A2 1D     LDX #$1D                
$2F46  20 71 2F  JSR L_2F71              
$2F49  AD 2E 40  LDA $402E               
$2F4C  D0 03     BNE L_2F51              
$2F4E  4C 56 2F  JMP L_2F56              

L_2F51:
$2F51  A9 50     LDA #$50                
$2F53  4C 58 2F  JMP L_2F58              

L_2F56:
; Called/jumped from: $2F4E
$2F56  A9 41     LDA #$41                

L_2F58:
; Called/jumped from: $2F53
$2F58  20 7A 0A  JSR L_0A7A              
$2F5B  8D 00 06  STA $0600               
$2F5E  A9 01     LDA #$01                
$2F60  8D 00 DA  STA $DA00               
$2F63  A9 4D     LDA #$4D                
$2F65  20 7A 0A  JSR L_0A7A              
$2F68  8D 01 06  STA $0601               
$2F6B  A9 01     LDA #$01                
$2F6D  8D 01 DA  STA $DA01               
$2F70  60        RTS                     

L_2F71:
; Called/jumped from: $2EF6, $2F08, $2F1A, $2F22, $2F34, $2F46
$2F71  8E 34 40  STX $4034               
$2F74  8D 0E 40  STA $400E               
$2F77  A9 00     LDA #$00                
$2F79  8D 0F 40  STA $400F               

L_2F7C:
; Called/jumped from: $2F8F
$2F7C  AD 0E 40  LDA $400E               
$2F7F  C9 0A     CMP #$0A                
$2F81  B0 03     BCS L_2F86              
$2F83  4C 92 2F  JMP L_2F92              

L_2F86:
$2F86  38        SEC                     
$2F87  E9 0A     SBC #$0A                
$2F89  8D 0E 40  STA $400E               
$2F8C  EE 0F 40  INC $400F               
$2F8F  4C 7C 2F  JMP L_2F7C              

L_2F92:
; Called/jumped from: $2F83
$2F92  AE 34 40  LDX $4034               
$2F95  AD 0F 40  LDA $400F               
$2F98  18        CLC                     
$2F99  69 30     ADC #$30                
$2F9B  9D E0 05  STA $05E0,X             
$2F9E  A9 01     LDA #$01                
$2FA0  9D E0 D9  STA $D9E0,X             
$2FA3  E8        INX                     
$2FA4  AD 0E 40  LDA $400E               
$2FA7  18        CLC                     
$2FA8  69 30     ADC #$30                
$2FAA  9D E0 05  STA $05E0,X             
$2FAD  A9 01     LDA #$01                
$2FAF  9D E0 D9  STA $D9E0,X             
$2FB2  60        RTS                     

L_2FB3:
; Called/jumped from: $2FC4, $3242, $3259, $3327
$2FB3  AE 2F 40  LDX $402F               
$2FB6  CA        DEX                     
$2FB7  BD B8 3C  LDA $3CB8,X             
$2FBA  8D 34 40  STA $4034               
$2FBD  BD C0 3C  LDA $3CC0,X             
$2FC0  8D 35 40  STA $4035               
$2FC3  60        RTS                     

L_2FC4:
; Called/jumped from: $2EC4
$2FC4  20 B3 2F  JSR L_2FB3              
$2FC7  AE 34 40  LDX $4034               
$2FCA  AC 35 40  LDY $4035               

L_2FCD:
; Called/jumped from: $2FD9
$2FCD  BD E0 05  LDA $05E0,X             
$2FD0  09 80     ORA #$80                
$2FD2  9D E0 05  STA $05E0,X             
$2FD5  E8        INX                     
$2FD6  88        DEY                     
$2FD7  F0 03     BEQ L_2FDC              
$2FD9  4C CD 2F  JMP L_2FCD              

L_2FDC:
$2FDC  60        RTS                     

SET_DATETIME_ADJUST_FIELD:
; Adjusts the currently selected date/time field according to the direction byte. Enforces field-specific wrap/range rules and calendar validity.
; Called/jumped from: $2BDB, $2BE6
$2FDD  AD 2F 40  LDA $402F               
$2FE0  C9 01     CMP #$01                
$2FE2  D0 03     BNE L_2FE7              
$2FE4  4C 14 30  JMP L_3014              

L_2FE7:
$2FE7  C9 02     CMP #$02                
$2FE9  D0 03     BNE L_2FEE              
$2FEB  4C 28 30  JMP L_3028              

L_2FEE:
$2FEE  C9 03     CMP #$03                
$2FF0  D0 03     BNE L_2FF5              
$2FF2  4C 3F 30  JMP L_303F              

L_2FF5:
$2FF5  C9 04     CMP #$04                
$2FF7  D0 03     BNE L_2FFC              
$2FF9  4C 57 30  JMP L_3057              

L_2FFC:
$2FFC  C9 05     CMP #$05                
$2FFE  D0 03     BNE L_3003              
$3000  4C 6E 30  JMP L_306E              

L_3003:
$3003  C9 06     CMP #$06                
$3005  D0 03     BNE L_300A              
$3007  4C 82 30  JMP L_3082              

L_300A:
$300A  C9 07     CMP #$07                
$300C  D0 03     BNE L_3011              
$300E  4C 96 30  JMP L_3096              

L_3011:
$3011  4C AA 30  JMP L_30AA              

L_3014:
; Called/jumped from: $2FE4
$3014  A9 00     LDA #$00                
$3016  8D 31 40  STA $4031               
$3019  A9 06     LDA #$06                
$301B  8D 32 40  STA $4032               
$301E  AD 27 40  LDA $4027               
$3021  20 B3 30  JSR L_30B3              
$3024  8D 27 40  STA $4027               
$3027  60        RTS                     

L_3028:
; Called/jumped from: $2FEB
$3028  A9 01     LDA #$01                
$302A  8D 31 40  STA $4031               
$302D  A9 0C     LDA #$0C                
$302F  8D 32 40  STA $4032               
$3032  AD 29 40  LDA $4029               
$3035  20 B3 30  JSR L_30B3              
$3038  8D 29 40  STA $4029               
$303B  20 05 31  JSR L_3105              
$303E  60        RTS                     

L_303F:
; Called/jumped from: $2FF2
$303F  20 E6 30  JSR L_30E6              
$3042  A9 01     LDA #$01                
$3044  8D 31 40  STA $4031               
$3047  AD F6 3C  LDA $3CF6               
$304A  8D 32 40  STA $4032               
$304D  AD 2A 40  LDA $402A               
$3050  20 B3 30  JSR L_30B3              
$3053  8D 2A 40  STA $402A               
$3056  60        RTS                     

L_3057:
; Called/jumped from: $2FF9
$3057  A9 00     LDA #$00                
$3059  8D 31 40  STA $4031               
$305C  A9 63     LDA #$63                
$305E  8D 32 40  STA $4032               
$3061  AD 28 40  LDA $4028               
$3064  20 B3 30  JSR L_30B3              
$3067  8D 28 40  STA $4028               
$306A  20 05 31  JSR L_3105              
$306D  60        RTS                     

L_306E:
; Called/jumped from: $3000
$306E  A9 01     LDA #$01                
$3070  8D 31 40  STA $4031               
$3073  A9 0C     LDA #$0C                
$3075  8D 32 40  STA $4032               
$3078  AD 2B 40  LDA $402B               
$307B  20 B3 30  JSR L_30B3              
$307E  8D 2B 40  STA $402B               
$3081  60        RTS                     

L_3082:
; Called/jumped from: $3007
$3082  A9 00     LDA #$00                
$3084  8D 31 40  STA $4031               
$3087  A9 3B     LDA #$3B                
$3089  8D 32 40  STA $4032               
$308C  AD 2C 40  LDA $402C               
$308F  20 B3 30  JSR L_30B3              
$3092  8D 2C 40  STA $402C               
$3095  60        RTS                     

L_3096:
; Called/jumped from: $300E
$3096  A9 00     LDA #$00                
$3098  8D 31 40  STA $4031               
$309B  A9 3B     LDA #$3B                
$309D  8D 32 40  STA $4032               
$30A0  AD 2D 40  LDA $402D               
$30A3  20 B3 30  JSR L_30B3              
$30A6  8D 2D 40  STA $402D               
$30A9  60        RTS                     

L_30AA:
; Called/jumped from: $3011
$30AA  AD 2E 40  LDA $402E               
$30AD  49 01     EOR #$01                
$30AF  8D 2E 40  STA $402E               
$30B2  60        RTS                     

L_30B3:
; Called/jumped from: $3021, $3035, $3050, $3064, $307B, $308F, $30A3
$30B3  8D 33 40  STA $4033               
$30B6  AD 30 40  LDA $4030               
$30B9  C9 01     CMP #$01                
$30BB  D0 03     BNE L_30C0              
$30BD  4C D3 30  JMP L_30D3              

L_30C0:
$30C0  AD 33 40  LDA $4033               
$30C3  CD 31 40  CMP $4031               
$30C6  F0 03     BEQ L_30CB              
$30C8  4C CF 30  JMP L_30CF              

L_30CB:
$30CB  AD 32 40  LDA $4032               
$30CE  60        RTS                     

L_30CF:
; Called/jumped from: $30C8
$30CF  38        SEC                     
$30D0  E9 01     SBC #$01                
$30D2  60        RTS                     

L_30D3:
; Called/jumped from: $30BD
$30D3  AD 33 40  LDA $4033               
$30D6  CD 32 40  CMP $4032               
$30D9  F0 03     BEQ L_30DE              
$30DB  4C E2 30  JMP L_30E2              

L_30DE:
$30DE  AD 31 40  LDA $4031               
$30E1  60        RTS                     

L_30E2:
; Called/jumped from: $30DB
$30E2  18        CLC                     
$30E3  69 01     ADC #$01                
$30E5  60        RTS                     

L_30E6:
; Called/jumped from: $303F, $3105, $3434
$30E6  AE 29 40  LDX $4029               
$30E9  CA        DEX                     
$30EA  BD AC 3C  LDA $3CAC,X             
$30ED  8D F6 3C  STA $3CF6               
$30F0  E0 01     CPX #$01                
$30F2  F0 03     BEQ L_30F7              
$30F4  4C 04 31  JMP L_3104              

L_30F7:
$30F7  AD 28 40  LDA $4028               
$30FA  29 03     AND #$03                
$30FC  F0 03     BEQ L_3101              
$30FE  4C 04 31  JMP L_3104              

L_3101:
$3101  EE F6 3C  INC $3CF6               

L_3104:
; Called/jumped from: $30F4, $30FE
$3104  60        RTS                     

L_3105:
; Called/jumped from: $303B, $306A, $345B, $342E
$3105  20 E6 30  JSR L_30E6              
$3108  AD 2A 40  LDA $402A               
$310B  CD F6 3C  CMP $3CF6               
$310E  B0 03     BCS L_3113              
$3110  4C 1E 31  JMP L_311E              

L_3113:
$3113  D0 03     BNE L_3118              
$3115  4C 1E 31  JMP L_311E              

L_3118:
$3118  AD F6 3C  LDA $3CF6               
$311B  8D 2A 40  STA $402A               

L_311E:
; Called/jumped from: $3110, $3115
$311E  60        RTS                     

L_311F:
; Called/jumped from: $2BF9
$311F  A9 14     LDA #$14                
$3121  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$3124  A9 15     LDA #$15                
$3126  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$3129  A2 14     LDX #$14                
$312B  A0 0A     LDY #$0A                
$312D  20 73 08  JSR SET_CURSOR          
$3130  A2 D7     LDX #$D7                
$3132  A0 3B     LDY #$3B                
$3134  20 91 08  JSR PRINT_ZSTRING_XY    
$3137  A2 15     LDX #$15                
$3139  A0 09     LDY #$09                
$313B  20 73 08  JSR SET_CURSOR          
$313E  A2 ED     LDX #$ED                
$3140  A0 3B     LDY #$3B                
$3142  20 91 08  JSR PRINT_ZSTRING_XY    
$3145  60        RTS                     

L_3146:
; Called/jumped from: $2C1C
$3146  A9 01     LDA #$01                
$3148  8D 2F 40  STA $402F               
$314B  A9 00     LDA #$00                
$314D  8D 36 40  STA $4036               
$3150  20 E7 31  JSR L_31E7              
$3153  20 C8 2E  JSR L_2EC8              
$3156  20 42 32  JSR L_3242              

L_3159:
; Called/jumped from: $315E, $31E0, $31A7, $3187, $31CA
$3159  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$315C  D0 03     BNE L_3161              
$315E  4C 59 31  JMP L_3159              

L_3161:
$3161  C9 0D     CMP #$0D                
$3163  D0 03     BNE L_3168              
$3165  4C CD 31  JMP L_31CD              

L_3168:
$3168  C9 1D     CMP #$1D                
$316A  D0 03     BNE L_316F              
$316C  4C 8A 31  JMP L_318A              

L_316F:
$316F  C9 11     CMP #$11                
$3171  D0 03     BNE L_3176              
$3173  4C 8A 31  JMP L_318A              

L_3176:
$3176  C9 9D     CMP #$9D                
$3178  D0 03     BNE L_317D              
$317A  4C AA 31  JMP L_31AA              

L_317D:
$317D  C9 91     CMP #$91                
$317F  D0 03     BNE L_3184              
$3181  4C AA 31  JMP L_31AA              

L_3184:
$3184  20 56 32  JSR L_3256              
$3187  4C 59 31  JMP L_3159              

L_318A:
; Called/jumped from: $316C, $3173
$318A  20 3E 32  JSR L_323E              
$318D  A9 00     LDA #$00                
$318F  8D 36 40  STA $4036               
$3192  EE 2F 40  INC $402F               
$3195  AD 2F 40  LDA $402F               
$3198  C9 09     CMP #$09                
$319A  B0 03     BCS L_319F              
$319C  4C A4 31  JMP L_31A4              

L_319F:
$319F  A9 01     LDA #$01                
$31A1  8D 2F 40  STA $402F               

L_31A4:
; Called/jumped from: $319C
$31A4  20 42 32  JSR L_3242              
$31A7  4C 59 31  JMP L_3159              

L_31AA:
; Called/jumped from: $317A, $3181
$31AA  20 3E 32  JSR L_323E              
$31AD  A9 00     LDA #$00                
$31AF  8D 36 40  STA $4036               
$31B2  AD 2F 40  LDA $402F               
$31B5  C9 01     CMP #$01                
$31B7  F0 03     BEQ L_31BC              
$31B9  4C C4 31  JMP L_31C4              

L_31BC:
$31BC  A9 08     LDA #$08                
$31BE  8D 2F 40  STA $402F               
$31C1  4C C7 31  JMP L_31C7              

L_31C4:
; Called/jumped from: $31B9
$31C4  CE 2F 40  DEC $402F               

L_31C7:
; Called/jumped from: $31C1
$31C7  20 42 32  JSR L_3242              
$31CA  4C 59 31  JMP L_3159              

L_31CD:
; Called/jumped from: $3165
$31CD  AD 36 40  LDA $4036               
$31D0  D0 03     BNE L_31D5              
$31D2  4C E3 31  JMP L_31E3              

L_31D5:
$31D5  20 3E 32  JSR L_323E              
$31D8  A9 00     LDA #$00                
$31DA  8D 36 40  STA $4036               
$31DD  20 42 32  JSR L_3242              
$31E0  4C 59 31  JMP L_3159              

L_31E3:
; Called/jumped from: $31D2
$31E3  20 74 2C  JSR L_2C74              
$31E6  60        RTS                     

L_31E7:
; Called/jumped from: $3150
$31E7  A9 11     LDA #$11                
$31E9  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$31EC  A9 12     LDA #$12                
$31EE  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$31F1  A9 13     LDA #$13                
$31F3  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$31F6  A9 14     LDA #$14                
$31F8  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$31FB  A9 15     LDA #$15                
$31FD  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$3200  A9 16     LDA #$16                
$3202  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$3205  A2 11     LDX #$11                
$3207  A0 0D     LDY #$0D                
$3209  20 73 08  JSR SET_CURSOR          
$320C  A2 00     LDX #$00                
$320E  A0 3C     LDY #$3C                
$3210  20 91 08  JSR PRINT_ZSTRING_XY    
$3213  A2 12     LDX #$12                
$3215  A0 05     LDY #$05                
$3217  20 73 08  JSR SET_CURSOR          
$321A  A2 0F     LDX #$0F                
$321C  A0 3C     LDY #$3C                
$321E  20 91 08  JSR PRINT_ZSTRING_XY    
$3221  A2 13     LDX #$13                
$3223  A0 05     LDY #$05                
$3225  20 73 08  JSR SET_CURSOR          
$3228  A2 2D     LDX #$2D                
$322A  A0 3C     LDY #$3C                
$322C  20 91 08  JSR PRINT_ZSTRING_XY    
$322F  A2 14     LDX #$14                
$3231  A0 07     LDY #$07                
$3233  20 73 08  JSR SET_CURSOR          
$3236  A2 4D     LDX #$4D                
$3238  A0 3C     LDY #$3C                
$323A  20 91 08  JSR PRINT_ZSTRING_XY    
$323D  60        RTS                     

L_323E:
; Called/jumped from: $318A, $31D5, $31AA, $3317, $3519
$323E  20 C8 2E  JSR L_2EC8              
$3241  60        RTS                     

L_3242:
; Called/jumped from: $3156, $31DD, $31A4, $31C7, $331F, $3323, $3521, $353F
$3242  20 B3 2F  JSR L_2FB3              
$3245  AD 36 40  LDA $4036               
$3248  18        CLC                     
$3249  6D 34 40  ADC $4034               
$324C  AA        TAX                     
$324D  BD E0 05  LDA $05E0,X             
$3250  09 80     ORA #$80                
$3252  9D E0 05  STA $05E0,X             
$3255  60        RTS                     

L_3256:
; Called/jumped from: $3184
$3256  8D 37 40  STA $4037               
$3259  20 B3 2F  JSR L_2FB3              
$325C  AD 2F 40  LDA $402F               
$325F  C9 01     CMP #$01                
$3261  D0 03     BNE L_3266              
$3263  4C A0 32  JMP L_32A0              

L_3266:
$3266  C9 08     CMP #$08                
$3268  D0 03     BNE L_326D              
$326A  4C D0 32  JMP L_32D0              

L_326D:
$326D  AD 37 40  LDA $4037               
$3270  C9 30     CMP #$30                
$3272  B0 03     BCS L_3277              
$3274  4C 17 33  JMP L_3317              

L_3277:
$3277  C9 3A     CMP #$3A                
$3279  90 03     BCC L_327E              
$327B  4C 17 33  JMP L_3317              

L_327E:
$327E  20 4A 33  JSR L_334A              
$3281  AD 39 40  LDA $4039               
$3284  D0 03     BNE L_3289              
$3286  4C 17 33  JMP L_3317              

L_3289:
$3289  20 27 33  JSR L_3327              
$328C  EE 36 40  INC $4036               
$328F  AD 36 40  LDA $4036               
$3292  CD 35 40  CMP $4035               
$3295  B0 03     BCS L_329A              
$3297  4C 23 33  JMP L_3323              

L_329A:
$329A  20 BF 33  JSR L_33BF              
$329D  4C 26 33  JMP L_3326              

L_32A0:
; Called/jumped from: $3263
$32A0  AD 37 40  LDA $4037               
$32A3  C9 41     CMP #$41                
$32A5  B0 03     BCS L_32AA              
$32A7  4C 17 33  JMP L_3317              

L_32AA:
$32AA  C9 5B     CMP #$5B                
$32AC  90 03     BCC L_32B1              
$32AE  4C 17 33  JMP L_3317              

L_32B1:
$32B1  20 27 33  JSR L_3327              
$32B4  AE 36 40  LDX $4036               
$32B7  AD 37 40  LDA $4037               
$32BA  9D 3A 40  STA $403A,X             
$32BD  EE 36 40  INC $4036               
$32C0  AD 36 40  LDA $4036               
$32C3  C9 03     CMP #$03                
$32C5  B0 03     BCS L_32CA              
$32C7  4C 23 33  JMP L_3323              

L_32CA:
$32CA  20 BF 33  JSR L_33BF              
$32CD  4C 26 33  JMP L_3326              

L_32D0:
; Called/jumped from: $326A
$32D0  AE 36 40  LDX $4036               
$32D3  E0 00     CPX #$00                
$32D5  F0 03     BEQ L_32DA              
$32D7  4C EE 32  JMP L_32EE              

L_32DA:
$32DA  AD 37 40  LDA $4037               
$32DD  C9 41     CMP #$41                
$32DF  D0 03     BNE L_32E4              
$32E1  4C F8 32  JMP L_32F8              

L_32E4:
$32E4  C9 50     CMP #$50                
$32E6  F0 03     BEQ L_32EB              
$32E8  4C 17 33  JMP L_3317              

L_32EB:
$32EB  4C F8 32  JMP L_32F8              

L_32EE:
; Called/jumped from: $32D7
$32EE  AD 37 40  LDA $4037               
$32F1  C9 4D     CMP #$4D                
$32F3  F0 03     BEQ L_32F8              
$32F5  4C 17 33  JMP L_3317              

L_32F8:
; Called/jumped from: $32E1, $32EB
$32F8  20 27 33  JSR L_3327              
$32FB  AE 36 40  LDX $4036               
$32FE  AD 37 40  LDA $4037               
$3301  9D 3A 40  STA $403A,X             
$3304  EE 36 40  INC $4036               
$3307  AD 36 40  LDA $4036               
$330A  C9 02     CMP #$02                
$330C  B0 03     BCS L_3311              
$330E  4C 23 33  JMP L_3323              

L_3311:
$3311  20 BF 33  JSR L_33BF              
$3314  4C 26 33  JMP L_3326              

L_3317:
; Called/jumped from: $32A7, $3274, $32AE, $327B, $32F5, $3286, $32E8
$3317  20 3E 32  JSR L_323E              
$331A  A9 00     LDA #$00                
$331C  8D 36 40  STA $4036               
$331F  20 42 32  JSR L_3242              
$3322  60        RTS                     

L_3323:
; Called/jumped from: $32C7, $330E, $3297
$3323  20 42 32  JSR L_3242              

L_3326:
; Called/jumped from: $32CD, $3314, $329D
$3326  60        RTS                     

L_3327:
; Called/jumped from: $32B1, $32F8, $3289
$3327  20 B3 2F  JSR L_2FB3              
$332A  AD 34 40  LDA $4034               
$332D  18        CLC                     
$332E  6D 36 40  ADC $4036               
$3331  AA        TAX                     
$3332  AD 37 40  LDA $4037               
$3335  20 7A 0A  JSR L_0A7A              
$3338  9D E0 05  STA $05E0,X             
$333B  A9 01     LDA #$01                
$333D  9D E0 D9  STA $D9E0,X             
$3340  AE 36 40  LDX $4036               
$3343  AD 37 40  LDA $4037               
$3346  9D 3A 40  STA $403A,X             
$3349  60        RTS                     

L_334A:
; Called/jumped from: $327E
$334A  A9 01     LDA #$01                
$334C  8D 39 40  STA $4039               
$334F  AD 36 40  LDA $4036               
$3352  F0 03     BEQ L_3357              
$3354  4C BE 33  JMP L_33BE              

L_3357:
$3357  AD 2F 40  LDA $402F               
$335A  C9 02     CMP #$02                
$335C  D0 03     BNE L_3361              
$335E  4C 80 33  JMP L_3380              

L_3361:
$3361  C9 05     CMP #$05                
$3363  D0 03     BNE L_3368              
$3365  4C 80 33  JMP L_3380              

L_3368:
$3368  C9 03     CMP #$03                
$336A  D0 03     BNE L_336F              
$336C  4C 94 33  JMP L_3394              

L_336F:
$336F  C9 06     CMP #$06                
$3371  D0 03     BNE L_3376              
$3373  4C A8 33  JMP L_33A8              

L_3376:
$3376  C9 07     CMP #$07                
$3378  D0 03     BNE L_337D              
$337A  4C A8 33  JMP L_33A8              

L_337D:
$337D  4C BE 33  JMP L_33BE              

L_3380:
; Called/jumped from: $335E, $3365
$3380  AD 37 40  LDA $4037               
$3383  C9 30     CMP #$30                
$3385  D0 03     BNE L_338A              
$3387  4C BE 33  JMP L_33BE              

L_338A:
$338A  C9 31     CMP #$31                
$338C  D0 03     BNE L_3391              
$338E  4C BE 33  JMP L_33BE              

L_3391:
$3391  4C B9 33  JMP L_33B9              

L_3394:
; Called/jumped from: $336C
$3394  AD 37 40  LDA $4037               
$3397  C9 30     CMP #$30                
$3399  B0 03     BCS L_339E              
$339B  4C B9 33  JMP L_33B9              

L_339E:
$339E  C9 34     CMP #$34                
$33A0  B0 03     BCS L_33A5              
$33A2  4C BE 33  JMP L_33BE              

L_33A5:
$33A5  4C B9 33  JMP L_33B9              

L_33A8:
; Called/jumped from: $3373, $337A
$33A8  AD 37 40  LDA $4037               
$33AB  C9 30     CMP #$30                
$33AD  B0 03     BCS L_33B2              
$33AF  4C B9 33  JMP L_33B9              

L_33B2:
$33B2  C9 36     CMP #$36                
$33B4  B0 03     BCS L_33B9              
$33B6  4C BE 33  JMP L_33BE              

L_33B9:
; Called/jumped from: $339B, $3391, $33AF, $33A5
$33B9  A9 00     LDA #$00                
$33BB  8D 39 40  STA $4039               

L_33BE:
; Called/jumped from: $3354, $3387, $338E, $33A2, $337D, $33B6
$33BE  60        RTS                     

L_33BF:
; Called/jumped from: $32CA, $3311, $329A
$33BF  AD 2F 40  LDA $402F               
$33C2  C9 01     CMP #$01                
$33C4  D0 03     BNE L_33C9              
$33C6  4C 96 34  JMP L_3496              

L_33C9:
$33C9  C9 08     CMP #$08                
$33CB  D0 03     BNE L_33D0              
$33CD  4C EE 34  JMP L_34EE              

L_33D0:
$33D0  AD 3A 40  LDA $403A               
$33D3  38        SEC                     
$33D4  E9 30     SBC #$30                
$33D6  8D 0E 40  STA $400E               
$33D9  0A        ASL A                   
$33DA  8D 0F 40  STA $400F               
$33DD  0A        ASL A                   
$33DE  0A        ASL A                   
$33DF  18        CLC                     
$33E0  6D 0F 40  ADC $400F               
$33E3  8D 0F 40  STA $400F               
$33E6  AD 3B 40  LDA $403B               
$33E9  38        SEC                     
$33EA  E9 30     SBC #$30                
$33EC  18        CLC                     
$33ED  6D 0F 40  ADC $400F               
$33F0  8D 38 40  STA $4038               
$33F3  AD 2F 40  LDA $402F               
$33F6  C9 02     CMP #$02                
$33F8  D0 03     BNE L_33FD              
$33FA  4C 1C 34  JMP L_341C              

L_33FD:
$33FD  C9 03     CMP #$03                
$33FF  D0 03     BNE L_3404              
$3401  4C 34 34  JMP L_3434              

L_3404:
$3404  C9 04     CMP #$04                
$3406  D0 03     BNE L_340B              
$3408  4C 55 34  JMP L_3455              

L_340B:
$340B  C9 05     CMP #$05                
$340D  D0 03     BNE L_3412              
$340F  4C 61 34  JMP L_3461              

L_3412:
$3412  C9 06     CMP #$06                
$3414  D0 03     BNE L_3419              
$3416  4C 76 34  JMP L_3476              

L_3419:
$3419  4C 86 34  JMP L_3486              

L_341C:
; Called/jumped from: $33FA
$341C  AD 38 40  LDA $4038               
$341F  D0 03     BNE L_3424              
$3421  4C 19 35  JMP L_3519              

L_3424:
$3424  C9 0D     CMP #$0D                
$3426  90 03     BCC L_342B              
$3428  4C 19 35  JMP L_3519              

L_342B:
$342B  8D 29 40  STA $4029               
$342E  20 05 31  JSR L_3105              
$3431  4C 25 35  JMP L_3525              

L_3434:
; Called/jumped from: $3401
$3434  20 E6 30  JSR L_30E6              
$3437  AD 38 40  LDA $4038               
$343A  D0 03     BNE L_343F              
$343C  4C 19 35  JMP L_3519              

L_343F:
$343F  CD F6 3C  CMP $3CF6               
$3442  B0 03     BCS L_3447              
$3444  4C 4F 34  JMP L_344F              

L_3447:
$3447  D0 03     BNE L_344C              
$3449  4C 4F 34  JMP L_344F              

L_344C:
$344C  4C 19 35  JMP L_3519              

L_344F:
; Called/jumped from: $3444, $3449
$344F  8D 2A 40  STA $402A               
$3452  4C 25 35  JMP L_3525              

L_3455:
; Called/jumped from: $3408
$3455  AD 38 40  LDA $4038               
$3458  8D 28 40  STA $4028               
$345B  20 05 31  JSR L_3105              
$345E  4C 25 35  JMP L_3525              

L_3461:
; Called/jumped from: $340F
$3461  AD 38 40  LDA $4038               
$3464  D0 03     BNE L_3469              
$3466  4C 19 35  JMP L_3519              

L_3469:
$3469  C9 0D     CMP #$0D                
$346B  90 03     BCC L_3470              
$346D  4C 19 35  JMP L_3519              

L_3470:
$3470  8D 2B 40  STA $402B               
$3473  4C 25 35  JMP L_3525              

L_3476:
; Called/jumped from: $3416
$3476  AD 38 40  LDA $4038               
$3479  C9 3C     CMP #$3C                
$347B  90 03     BCC L_3480              
$347D  4C 19 35  JMP L_3519              

L_3480:
$3480  8D 2C 40  STA $402C               
$3483  4C 25 35  JMP L_3525              

L_3486:
; Called/jumped from: $3419
$3486  AD 38 40  LDA $4038               
$3489  C9 3C     CMP #$3C                
$348B  90 03     BCC L_3490              
$348D  4C 19 35  JMP L_3519              

L_3490:
$3490  8D 2D 40  STA $402D               
$3493  4C 25 35  JMP L_3525              

L_3496:
; Called/jumped from: $33C6
$3496  A2 00     LDX #$00                

L_3498:
; Called/jumped from: $34E8
$3498  AD 3A 40  LDA $403A               
$349B  DD 97 3C  CMP $3C97,X             
$349E  F0 03     BEQ L_34A3              
$34A0  4C DF 34  JMP L_34DF              

L_34A3:
$34A3  AD 3B 40  LDA $403B               
$34A6  DD 98 3C  CMP $3C98,X             
$34A9  F0 03     BEQ L_34AE              
$34AB  4C DF 34  JMP L_34DF              

L_34AE:
$34AE  AD 3C 40  LDA $403C               
$34B1  DD 99 3C  CMP $3C99,X             
$34B4  F0 03     BEQ L_34B9              
$34B6  4C DF 34  JMP L_34DF              

L_34B9:
$34B9  8A        TXA                     
$34BA  8D 0E 40  STA $400E               
$34BD  A9 00     LDA #$00                
$34BF  8D 0F 40  STA $400F               

L_34C2:
; Called/jumped from: $34D3
$34C2  AD 0E 40  LDA $400E               
$34C5  D0 03     BNE L_34CA              
$34C7  4C D6 34  JMP L_34D6              

L_34CA:
$34CA  38        SEC                     
$34CB  E9 03     SBC #$03                
$34CD  8D 0E 40  STA $400E               
$34D0  EE 0F 40  INC $400F               
$34D3  4C C2 34  JMP L_34C2              

L_34D6:
; Called/jumped from: $34C7
$34D6  AD 0F 40  LDA $400F               
$34D9  8D 27 40  STA $4027               
$34DC  4C 25 35  JMP L_3525              

L_34DF:
; Called/jumped from: $34A0, $34AB, $34B6
$34DF  8A        TXA                     
$34E0  18        CLC                     
$34E1  69 03     ADC #$03                
$34E3  AA        TAX                     
$34E4  E0 15     CPX #$15                
$34E6  B0 03     BCS L_34EB              
$34E8  4C 98 34  JMP L_3498              

L_34EB:
$34EB  4C 19 35  JMP L_3519              

L_34EE:
; Called/jumped from: $33CD
$34EE  AD 3B 40  LDA $403B               
$34F1  C9 4D     CMP #$4D                
$34F3  F0 03     BEQ L_34F8              
$34F5  4C 19 35  JMP L_3519              

L_34F8:
$34F8  AD 3A 40  LDA $403A               
$34FB  C9 41     CMP #$41                
$34FD  D0 03     BNE L_3502              
$34FF  4C 11 35  JMP L_3511              

L_3502:
$3502  C9 50     CMP #$50                
$3504  F0 03     BEQ L_3509              
$3506  4C 19 35  JMP L_3519              

L_3509:
$3509  A9 01     LDA #$01                
$350B  8D 2E 40  STA $402E               
$350E  4C 25 35  JMP L_3525              

L_3511:
; Called/jumped from: $34FF
$3511  A9 00     LDA #$00                
$3513  8D 2E 40  STA $402E               
$3516  4C 25 35  JMP L_3525              

L_3519:
; Called/jumped from: $34F5, $3421, $34EB, $343C, $3428, $3506, $3466, $347D, $346D, $344C, $348D
$3519  20 3E 32  JSR L_323E              
$351C  A9 00     LDA #$00                
$351E  8D 36 40  STA $4036               
$3521  20 42 32  JSR L_3242              
$3524  60        RTS                     

L_3525:
; Called/jumped from: $3516, $345E, $3431, $350E, $34DC, $3452, $3483, $3473, $3493
$3525  A9 00     LDA #$00                
$3527  8D 36 40  STA $4036               
$352A  20 C8 2E  JSR L_2EC8              
$352D  EE 2F 40  INC $402F               
$3530  AD 2F 40  LDA $402F               
$3533  C9 09     CMP #$09                
$3535  B0 03     BCS L_353A              
$3537  4C 3F 35  JMP L_353F              

L_353A:
$353A  A9 01     LDA #$01                
$353C  8D 2F 40  STA $402F               

L_353F:
; Called/jumped from: $3537
$353F  20 42 32  JSR L_3242              
$3542  60        RTS                     

STR_3543:
$3543            .text "RTC-TOOLS V1.14",0

STR_3553:
$3553            .text "CMD RTC MANAGEMENT",0

STR_3566:
$3566            .text "PROGRAMMED BY T.CHRISTOPH",0

STR_3580:
$3580            .text "PLEASE WAIT",0

STR_358C:
$358C            .text "1. LIST SUPPORTED RTC DEVICES",0

STR_35AA:
$35AA            .text "2. SEARCH FOR RTC DEVICES",0

STR_35C4:
$35C4            .text "3. VIEW DETECTED CLOCKS",0

STR_35DC:
$35DC            .text "4. SET DATE AND TIME",0

STR_35F1:
$35F1            .text "5. ADOPT DISPLAYED TIME FOR ALL DEVICES",0

STR_3619:
$3619            .text "6. UPDATE ONE CLOCK",0

STR_362D:
$362D            .text "7. INTERNET TIME",0
$363E  43 00                                            .byte $43,$00

STR_3640:
$3640            .text "PRESS A KEY (1-7) FOR SELECTION",0

STR_3660:
$3660            .text "PRESS ANY KEY TO CONTINUE",0

STR_367A:
$367A            .text "SUPPORTED RTC DEVICES",0

STR_3690:
$3690            .text "CMD FD-2000 / FD-4000 / GFD-4000 RTC",0

STR_36B5:
$36B5            .text "CMD HD-SERIES RTC",0

STR_36C7:
$36C7            .text "CMD RAMLINK / RAMLINK/XL RTC",0

STR_36E4:
$36E4            .text "CMD SMARTMOUSE RTC",0

STR_36F7:
$36F7            .text "CMD SMARTTRACK RTC",0

STR_370A:
$370A            .text "SD2IEC / UIEC RTC",0

STR_371C:
$371C            .text "ULTIMATE 64 / C64 ULTIMATE RTC",0

STR_373B:
$373B            .text "SEARCH FOR RTC DEVICES",0

STR_3752:
$3752            .text "VIEW DETECTED CLOCKS",0

STR_3767:
$3767            .text "SET DATE AND TIME",0

STR_3779:
$3779            .text "ADOPT DISPLAYED TIME",0

STR_378E:
$378E            .text "UPDATE ONE CLOCK",0

STR_379F:
$379F            .text "REMOVE JOYSTICKS BEFORE SEARCH.",0

STR_37BF:
$37BF            .text "LEAVE SMARTMOUSE/TRACK CONNECTED.",0

STR_37E1:
$37E1            .text "ENSURE ALL RTC CONTAINING IEC DEVICES",0

STR_3807:
$3807            .text "ARE CONNECTED",0

STR_3815:
$3815            .text "PRESS Y TO SEARCH OR N TO CANCEL",0

STR_3836:
$3836            .text "SCANNING: ULTIMATE RTC",0

STR_384D:
$384D            .text "SCANNING: COMPLETE",0

STR_3860:
$3860            .text "CONTROL PORT 1",0

STR_386F:
$386F            .text "CONTROL PORT 2",0

STR_387E:
$387E            .text "CMD IEC RTC",0

STR_388A:
$388A            .text "SD2IEC / UIEC RTC",0

STR_389C:
$389C            .text "ULTIMATE 64 RTC PRESENT",0

STR_38B4:
$38B4            .text "ULTIMATE 64 RTC",0

STR_38C4:
$38C4            .text "SD2IEC/UIEC RTC",0

STR_38D4:
$38D4            .text " SD2IEC/UIEC RTC",0

STR_38E5:
$38E5            .text " SD2IEC/UIEC - RTC PRESENT",0

STR_3900:
$3900            .text " SD2IEC/UIEC - NO RTC",0

STR_3916:
$3916            .text "PORT1   CMD SMARTTRACK/SMARTMOUSE",0

STR_3938:
$3938            .text "PORT2   CMD SMARTTRACK/SMARTMOUSE",0

STR_395A:
$395A            .text "DEV ",0

STR_395F:
$395F            .text "CMD HD",0

STR_3966:
$3966            .text "CMD FD SERIES",0

STR_3974:
$3974            .text "CMD RAMLINK",0

STR_3980:
$3980            .text " - RTC PRESENT",0

STR_398F:
$398F            .text " - NO RTC",0

STR_3999:
$3999            .text " CMD IEC DEVICES FOUND: ",0

STR_39B2:
$39B2            .text " CMD SMART DEVICES FOUND: ",0

STR_39CD:
$39CD            .text " ULTIMATE/C64 ULTIMATE FOUND: ",0

STR_39EC:
$39EC            .text " SD2IEC / UIEC DEVICES FOUND: ",0

STR_3A0B:
$3A0B            .text " RTC DEVICES FOUND: ",0

STR_3A20:
$3A20            .text "NO COMPATIBLE RTC WAS DETECTED.",0

STR_3A40:
$3A40            .text "NO RTC DEVICES HAVE BEEN FOUND.",0

STR_3A60:
$3A60            .text "DETECTED RTC DEVICES",0

STR_3A75:
$3A75            .text "DETECTED RTC DEVICES - CONTINUED",0

STR_3A96:
$3A96            .text "DOS: ",0

STR_3A9C:
$3A9C            .text "CLOCK READ FAILED",0
$3AAE  20 23 00                                         .byte $20,$23,$00

STR_3AB1:
$3AB1            .text "TIME TO ADOPT:",0
$3AC0  4F 4B 00                                         .byte $4F,$4B,$00

STR_3AC3:
$3AC3            .text "FAILED",0

STR_3ACA:
$3ACA            .text "ADOPTION COMPLETE",0
$3ADC  00                                               .byte $00

STR_3ADD:
$3ADD            .text "SELECT RTC TO UPDATE",0

STR_3AF2:
$3AF2            .text "0=MAIN MENU  ENTER RTC NUMBER",0

STR_3B10:
$3B10            .text "RTC NUMBER: ",0

STR_3B1D:
$3B1D            .text "PORT ",0

STR_3B23:
$3B23            .text " CMD SMARTTRACK/SMARTMOUSE",0

STR_3B3E:
$3B3E            .text "SELECTION: ",0

STR_3B4A:
$3B4A            .text "INVALID SELECTION.",0

STR_3B5D:
$3B5D            .text "SET ",0

STR_3B62:
$3B62            .text " TO:",0

STR_3B67:
$3B67            .text "RTC UPDATE OK",0

STR_3B75:
$3B75            .text "RTC UPDATE FAILED",0

STR_3B87:
$3B87            .text "DATE           CLOCK",0

STR_3B9C:
$3B9C            .text "USE <+> OR <-> TO ADJUST",0

STR_3BB5:
$3BB5            .text "<RETURN> ACCEPT   <T> TYPE VALUES",0

STR_3BD7:
$3BD7            .text "PRESS <RETURN> TO SET",0

STR_3BED:
$3BED            .text "OR (SPACE) TO REDO",0

STR_3C00:
$3C00            .text "TYPE IN VALUES",0

STR_3C0F:
$3C0F            .text "TYPING MOVES TO NEXT POSITION",0

STR_3C2D:
$3C2D            .text "CURSOR KEYS MOVE FIELD TO FIELD",0

STR_3C4D:
$3C4D            .text "<RETURN> TO ACCEPT AND EXIT",0
$3C69  43 4D 44 20 48 44 43 4D 44 20 46 44 43 4D 44 20  .byte $43,$4D,$44,$20,$48,$44,$43,$4D,$44,$20,$46,$44,$43,$4D,$44,$20
$3C79  52 4C 53 55 4E 2E 4D 4F 4E 2E 54 55 45 2E 57 45  .byte $52,$4C,$53,$55,$4E,$2E,$4D,$4F,$4E,$2E,$54,$55,$45,$2E,$57,$45
$3C89  44 2E 54 48 55 2E 46 52 49 2E 53 41 54 2E 53 55  .byte $44,$2E,$54,$48,$55,$2E,$46,$52,$49,$2E,$53,$41,$54,$2E,$53,$55
$3C99  4E 4D 4F 4E 54 55 45 57 45 44 54 48 55 46 52 49  .byte $4E,$4D,$4F,$4E,$54,$55,$45,$57,$45,$44,$54,$48,$55,$46,$52,$49
$3CA9  53 41 54 1F 1C 1F 1E 1F 1E 1F 1F 1E 1F 1E 1F 06  .byte $53,$41,$54,$1F,$1C,$1F,$1E,$1F,$1E,$1F,$1F,$1E,$1F,$1E,$1F,$06
$3CB9  0B 0E 11 17 1A 1D 20 03 02 02 02 02 02 02 02 00  .byte $0B,$0E,$11,$17,$1A,$1D,$20,$03,$02,$02,$02,$02,$02,$02,$02,$00
$3CC9  08 10 18 20 28 30 38 40 48 50 58 60 68 70 78 80  .byte $08,$10,$18,$20,$28,$30,$38,$40,$48,$50,$58,$60,$68,$70,$78,$80
$3CD9  88 90 98 A0 A8 B0 B8 C0 C8 00 00 00 00 00 00 00  .byte $88,$90,$98,$A0,$A8,$B0,$B8,$C0,$C8,$00,$00,$00,$00,$00,$00,$00
$3CE9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3CF9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D09  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D19  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D29  00 00 3C 3D 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$3C,$3D,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D39  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D49  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D59  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D69  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D79  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D89  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3D99  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DA9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DB9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DC9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DD9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DE9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3DF9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E09  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E19  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E29  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E39  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E49  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E59  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E69  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E79  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E89  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3E99  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3EA9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3EB9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3EC9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3ED9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3EE9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3EF9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F09  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F19  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F29  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F39  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F49  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F59  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F69  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F79  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F89  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3F99  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FA9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FB9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FC9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FD9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FE9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$3FF9  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$4009  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$4019  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$4029  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$4039  00 00 00 00                                      .byte $00,$00,$00,$00

L_403D:
; Called/jumped from: $108F
$403D  8D D2 3D  STA $3DD2               
$4040  8D D3 3D  STA $3DD3               
$4043  8D D4 3D  STA $3DD4               
$4046  8D D5 3D  STA $3DD5               
$4049  60        RTS                     

L_404A:
; Called/jumped from: $1244
$404A  A9 09     LDA #$09                
$404C  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$404F  A9 0A     LDA #$0A                
$4051  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$4054  A9 0B     LDA #$0B                
$4056  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$4059  A9 0C     LDA #$0C                
$405B  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$405E  A9 0D     LDA #$0D                
$4060  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$4063  A9 0E     LDA #$0E                
$4065  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$4068  A9 0F     LDA #$0F                
$406A  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$406D  CE D9 3D  DEC $3DD9               
$4070  CE D9 3D  DEC $3DD9               
$4073  CE D9 3D  DEC $3DD9               
$4076  CE D9 3D  DEC $3DD9               
$4079  CE D9 3D  DEC $3DD9               
$407C  60        RTS                     

L_407D:
; Called/jumped from: $0F5E
$407D  A2 0F     LDX #$0F                
$407F  A0 00     LDY #$00                
$4081  20 73 08  JSR SET_CURSOR          
$4084  A2 09     LDX #$09                
$4086  A0 4E     LDY #$4E                
$4088  20 91 08  JSR PRINT_ZSTRING_XY    
$408B  A2 18     LDX #$18                
$408D  A0 04     LDY #$04                
$408F  20 73 08  JSR SET_CURSOR          
$4092  A2 1C     LDX #$1C                
$4094  A0 4E     LDY #$4E                
$4096  20 91 08  JSR PRINT_ZSTRING_XY    
$4099  60        RTS                     

L_409A:
; Called/jumped from: $0FE5
$409A  20 0B 41  JSR L_410B              
$409D  4C E1 0E  JMP L_0EE1              

L_40A0:
; Called/jumped from: $0FE8
$40A0  C9 38     CMP #$38                
$40A2  D0 03     BNE L_40A7              
$40A4  4C AA 40  JMP L_40AA              

L_40A7:
$40A7  4C 76 0F  JMP L_0F76              

L_40AA:
; Called/jumped from: $40A4
$40AA  4C 3A 08  JMP L_083A              

L_40AD:
; Called/jumped from: $0D55
$40AD  A5 BA     LDA $BA                 
$40AF  F0 03     BEQ L_40B4              
$40B1  4C B6 40  JMP L_40B6              

L_40B4:
$40B4  A9 08     LDA #$08                

L_40B6:
; Called/jumped from: $40B1
$40B6  8D 5C 50  STA $505C               
$40B9  A9 00     LDA #$00                
$40BB  8D 64 50  STA $5064               
$40BE  8D 65 50  STA $5065               
$40C1  20 B2 44  JSR L_44B2              
$40C4  AD 5F 50  LDA $505F               
$40C7  F0 03     BEQ L_40CC              
$40C9  4C F1 40  JMP L_40F1              

L_40CC:
$40CC  A9 00     LDA #$00                
$40CE  8D DD 50  STA $50DD               
$40D1  8D DE 50  STA $50DE               
$40D4  A9 01     LDA #$01                
$40D6  8D 5D 50  STA $505D               
$40D9  20 CF 46  JSR RTC_CONFIG_SAVE     
$40DC  AD 5D 50  LDA $505D               
$40DF  F0 03     BEQ L_40E4              
$40E1  4C F1 40  JMP L_40F1              

L_40E4:
$40E4  A9 00     LDA #$00                
$40E6  8D DD 50  STA $50DD               
$40E9  8D DE 50  STA $50DE               
$40EC  A9 01     LDA #$01                
$40EE  8D 5D 50  STA $505D               

L_40F1:
; Called/jumped from: $40C9, $40E1
$40F1  20 DF 47  JSR L_47DF              
$40F4  AD E7 50  LDA $50E7               
$40F7  D0 03     BNE L_40FC              
$40F9  4C 07 41  JMP L_4107              

L_40FC:
$40FC  A9 00     LDA #$00                
$40FE  8D 30 3D  STA $3D30               
$4101  A9 01     LDA #$01                
$4103  8D 33 3D  STA $3D33               
$4106  60        RTS                     

L_4107:
; Called/jumped from: $40F9
$4107  20 59 0D  JSR L_0D59              
$410A  60        RTS                     

L_410B:
; Called/jumped from: $409A
$410B  A9 00     LDA #$00                
$410D  8D 64 50  STA $5064               
$4110  8D 65 50  STA $5065               
$4113  20 B2 44  JSR L_44B2              
$4116  20 1B 46  JSR L_461B              

L_4119:
; Called/jumped from: $4249
$4119  A2 3C     LDX #$3C                
$411B  A0 4E     LDY #$4E                
$411D  A9 0D     LDA #$0D                
$411F  20 ED 08  JSR L_08ED              
$4122  A2 05     LDX #$05                
$4124  A0 06     LDY #$06                
$4126  20 73 08  JSR SET_CURSOR          
$4129  A2 4A     LDX #$4A                
$412B  A0 4E     LDY #$4E                
$412D  20 91 08  JSR PRINT_ZSTRING_XY    
$4130  20 FF 43  JSR L_43FF              
$4133  AD 5D 50  LDA $505D               
$4136  F0 03     BEQ L_413B              
$4138  4C 49 41  JMP L_4149              

L_413B:
$413B  A2 06     LDX #$06                
$413D  A0 01     LDY #$01                
$413F  20 73 08  JSR SET_CURSOR          
$4142  A2 5F     LDX #$5F                
$4144  A0 4E     LDY #$4E                
$4146  20 91 08  JSR PRINT_ZSTRING_XY    

L_4149:
; Called/jumped from: $4138
$4149  A2 08     LDX #$08                
$414B  A0 07     LDY #$07                
$414D  20 73 08  JSR SET_CURSOR          
$4150  A2 77     LDX #$77                
$4152  A0 4E     LDY #$4E                
$4154  20 91 08  JSR PRINT_ZSTRING_XY    
$4157  A2 09     LDX #$09                
$4159  A0 07     LDY #$07                
$415B  20 73 08  JSR SET_CURSOR          
$415E  A2 91     LDX #$91                
$4160  A0 4E     LDY #$4E                
$4162  20 91 08  JSR PRINT_ZSTRING_XY    
$4165  A2 0A     LDX #$0A                
$4167  A0 07     LDY #$07                
$4169  20 73 08  JSR SET_CURSOR          
$416C  A2 A6     LDX #$A6                
$416E  A0 4E     LDY #$4E                
$4170  20 4C 51  JSR L_514C              
$4173  A2 18     LDX #$18                
$4175  A0 04     LDY #$04                
$4177  20 73 08  JSR SET_CURSOR          
$417A  A2 BD     LDX #$BD                
$417C  A0 4E     LDY #$4E                
$417E  20 91 08  JSR PRINT_ZSTRING_XY    
$4181  AD 64 50  LDA $5064               
$4184  D0 03     BNE L_4189              
$4186  4C C9 41  JMP L_41C9              

L_4189:
$4189  A9 15     LDA #$15                
$418B  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$418E  A2 15     LDX #$15                
$4190  A0 01     LDY #$01                
$4192  20 73 08  JSR SET_CURSOR          
$4195  A2 84     LDX #$84                
$4197  A0 4F     LDY #$4F                
$4199  20 91 08  JSR PRINT_ZSTRING_XY    
$419C  A0 00     LDY #$00                

L_419E:
; Called/jumped from: $41B6
$419E  CC 65 50  CPY $5065               
$41A1  90 03     BCC L_41A6              
$41A3  4C B9 41  JMP L_41B9              

L_41A6:
$41A6  C0 1B     CPY #$1B                
$41A8  90 03     BCC L_41AD              
$41AA  4C B9 41  JMP L_41B9              

L_41AD:
$41AD  B9 66 50  LDA $5066,Y             
$41B0  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$41B3  C8        INY                     
$41B4  F0 03     BEQ L_41B9              
$41B6  4C 9E 41  JMP L_419E              

L_41B9:
; Called/jumped from: $41A3, $41AA
$41B9  20 60 42  JSR L_4260              
$41BC  A9 15     LDA #$15                
$41BE  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$41C1  A9 00     LDA #$00                
$41C3  8D 64 50  STA $5064               
$41C6  8D 65 50  STA $5065               

L_41C9:
; Called/jumped from: $4186, $41CE, $41E6, $4252
$41C9  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$41CC  D0 03     BNE L_41D1              
$41CE  4C C9 41  JMP L_41C9              

L_41D1:
$41D1  C9 31     CMP #$31                
$41D3  D0 03     BNE L_41D8              
$41D5  4C E9 41  JMP L_41E9              

L_41D8:
$41D8  C9 32     CMP #$32                
$41DA  D0 03     BNE L_41DF              
$41DC  4C 46 42  JMP L_4246              

L_41DF:
$41DF  C9 33     CMP #$33                
$41E1  D0 03     BNE L_41E6              

INTERNET_MENU_CHANGE_UTC_DISPATCH:
$41E3  4C 82 42  JMP UTC_EDITOR_ENTRY    

L_41E6:
$41E6  4C C9 41  JMP L_41C9              

L_41E9:
; Called/jumped from: $41D5
$41E9  AD 5D 50  LDA $505D               
$41EC  F0 03     BEQ L_41F1              
$41EE  4C 02 42  JMP L_4202              

L_41F1:
$41F1  A2 15     LDX #$15                
$41F3  A0 09     LDY #$09                
$41F5  20 73 08  JSR SET_CURSOR          
$41F8  A2 DD     LDX #$DD                
$41FA  A0 4E     LDY #$4E                
$41FC  20 91 08  JSR PRINT_ZSTRING_XY    
$41FF  4C 4C 42  JMP L_424C              

L_4202:
; Called/jumped from: $41EE
$4202  20 A4 51  JSR L_51A4              
$4205  A2 15     LDX #$15                
$4207  A0 03     LDY #$03                
$4209  20 73 08  JSR SET_CURSOR          
$420C  A2 F3     LDX #$F3                
$420E  A0 4E     LDY #$4E                
$4210  20 91 08  JSR PRINT_ZSTRING_XY    
$4213  20 DF 47  JSR L_47DF              
$4216  20 A4 51  JSR L_51A4              
$4219  A2 14     LDX #$14                
$421B  A0 01     LDY #$01                
$421D  20 73 08  JSR SET_CURSOR          
$4220  AD E7 50  LDA $50E7               
$4223  D0 03     BNE L_4228              
$4225  4C 3C 42  JMP L_423C              

L_4228:
$4228  A2 16     LDX #$16                
$422A  A0 4F     LDY #$4F                
$422C  20 BC 52  JSR L_52BC              
$422F  A9 00     LDA #$00                
$4231  8D 30 3D  STA $3D30               
$4234  A9 01     LDA #$01                
$4236  8D 33 3D  STA $3D33               
$4239  4C 4C 42  JMP L_424C              

L_423C:
; Called/jumped from: $4225
$423C  A2 2D     LDX #$2D                
$423E  A0 4F     LDY #$4F                
$4240  20 CB 52  JSR L_52CB              
$4243  4C 4C 42  JMP L_424C              

L_4246:
; Called/jumped from: $41DC
$4246  20 83 42  JSR L_4283              
$4249  4C 19 41  JMP L_4119              

L_424C:
; Called/jumped from: $41FF, $4239, $4243
$424C  20 60 42  JSR L_4260              
$424F  20 A4 51  JSR L_51A4              
$4252  4C C9 41  JMP L_41C9              

L_4255:
; Called/jumped from: $430E, $4322, $433E, $435B
$4255  A9 0E     LDA #$0E                
$4257  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$425A  A9 0F     LDA #$0F                
$425C  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$425F  60        RTS                     

L_4260:
; Called/jumped from: $433B, $4358, $41B9, $424C
$4260  A2 05     LDX #$05                

L_4262:
; Called/jumped from: $427E
$4262  8E DA 50  STX $50DA               
$4265  A5 A2     LDA $A2                  ; jiffy clock low byte
$4267  8D 4B 51  STA $514B               

L_426A:
; Called/jumped from: $4275
$426A  A5 A2     LDA $A2                  ; jiffy clock low byte
$426C  38        SEC                     
$426D  ED 4B 51  SBC $514B               
$4270  CD 2B 3D  CMP $3D2B               
$4273  B0 03     BCS L_4278              
$4275  4C 6A 42  JMP L_426A              

L_4278:
$4278  AE DA 50  LDX $50DA               
$427B  CA        DEX                     
$427C  F0 03     BEQ L_4281              
$427E  4C 62 42  JMP L_4262              

L_4281:
$4281  60        RTS                     

UTC_EDITOR_ENTRY:
; SET UTC OFFSET entry. Saves the original UTC value, draws the centered current offset and instructions, then enters the UTC key loop.
; Called/jumped from: $41E3
$4282  60        RTS                     

L_4283:
; Called/jumped from: $4246
$4283  AD DD 50  LDA $50DD               
$4286  8D DB 50  STA $50DB               
$4289  AD DE 50  LDA $50DE               
$428C  8D DC 50  STA $50DC               
$428F  A2 91     LDX #$91                
$4291  A0 4F     LDY #$4F                
$4293  A9 0E     LDA #$0E                
$4295  20 ED 08  JSR L_08ED              
$4298  A2 05     LDX #$05                
$429A  A0 06     LDY #$06                
$429C  20 73 08  JSR SET_CURSOR          
$429F  A2 4A     LDX #$4A                
$42A1  A0 4E     LDY #$4E                
$42A3  20 91 08  JSR PRINT_ZSTRING_XY    
$42A6  20 FF 43  JSR L_43FF              
$42A9  A2 08     LDX #$08                
$42AB  A0 01     LDY #$01                
$42AD  20 73 08  JSR SET_CURSOR          
$42B0  A2 DA     LDX #$DA                
$42B2  A0 52     LDY #$52                
$42B4  20 91 08  JSR PRINT_ZSTRING_XY    
$42B7  A2 09     LDX #$09                
$42B9  A0 05     LDY #$05                
$42BB  20 73 08  JSR SET_CURSOR          
$42BE  A2 01     LDX #$01                
$42C0  A0 53     LDY #$53                
$42C2  20 91 08  JSR PRINT_ZSTRING_XY    

UTC_EDITOR_KEY_LOOP:
; GETIN loop for the UTC editor. Dispatches +, -, RETURN, and X. + and - are redirected to custom physical-key repeat wrappers.
; Called/jumped from: $42CA, $544C, $42E9
$42C5  20 E4 FF  JSR $FFE4                ; KERNAL GETIN
$42C8  D0 03     BNE L_42CD              
$42CA  4C C5 42  JMP UTC_EDITOR_KEY_LOOP 

L_42CD:
$42CD  C9 2B     CMP #$2B                
$42CF  D0 03     BNE L_42D4              
$42D1  4C 82 53  JMP UTC_PLUS_REPEAT_WRAPPER ; UTC +/- dispatch into custom repeat wrapper

L_42D4:
$42D4  C9 2D     CMP #$2D                
$42D6  D0 03     BNE L_42DB              
$42D8  4C E4 53  JMP UTC_MINUS_REPEAT_WRAPPER ; UTC +/- dispatch into custom repeat wrapper

L_42DB:
$42DB  C9 0D     CMP #$0D                
$42DD  D0 03     BNE L_42E2              
$42DF  4C 09 43  JMP UTC_EDITOR_ACCEPT   

L_42E2:
$42E2  C9 58     CMP #$58                
$42E4  D0 03     BNE L_42E9              
$42E6  4C 5F 43  JMP UTC_EDITOR_CANCEL   

L_42E9:
$42E9  4C C5 42  JMP UTC_EDITOR_KEY_LOOP 
$42EC  20 6C 43 20 FE 42 4C C5 42 20 B4 43 20 FE 42 4C  .byte $20,$6C,$43,$20,$FE,$42,$4C,$C5,$42,$20,$B4,$43,$20,$FE,$42,$4C
$42FC  C5 42                                            .byte $C5,$42

UTC_EDITOR_REPAINT:
; Repaints only the changing UTC value at the aligned dynamic-value column, avoiding a full-screen redraw.
; Called/jumped from: $538A, $53B9, $53EC, $541B
$42FE  A2 05     LDX #$05                
$4300  A0 1A     LDY #$1A                
$4302  20 73 08  JSR SET_CURSOR          
$4305  20 FF 43  JSR L_43FF              
$4308  60        RTS                     

UTC_EDITOR_ACCEPT:
; Accept path. Commits the edited offset, writes RTC CONFIG, displays transient save status, and returns to Internet Time.
; Called/jumped from: $42DF
$4309  A9 01     LDA #$01                
$430B  8D 5D 50  STA $505D               
$430E  20 55 42  JSR L_4255              
$4311  A2 0E     LDX #$0E                
$4313  A0 01     LDY #$01                
$4315  20 73 08  JSR SET_CURSOR          
$4318  A2 48     LDX #$48                
$431A  A0 4F     LDY #$4F                
$431C  20 91 08  JSR PRINT_ZSTRING_XY    
$431F  20 CF 46  JSR RTC_CONFIG_SAVE     
$4322  20 55 42  JSR L_4255              
$4325  A2 0E     LDX #$0E                
$4327  A0 01     LDY #$01                
$4329  20 73 08  JSR SET_CURSOR          
$432C  AD 5E 50  LDA $505E               
$432F  D0 03     BNE L_4334              
$4331  4C 42 43  JMP L_4342              

L_4334:
$4334  A2 5A     LDX #$5A                
$4336  A0 4F     LDY #$4F                
$4338  20 91 08  JSR PRINT_ZSTRING_XY    
$433B  20 60 42  JSR L_4260              
$433E  20 55 42  JSR L_4255              
$4341  60        RTS                     

L_4342:
; Called/jumped from: $4331
$4342  AD DB 50  LDA $50DB               
$4345  8D DD 50  STA $50DD               
$4348  AD DC 50  LDA $50DC               
$434B  8D DE 50  STA $50DE               
$434E  A2 6C     LDX #$6C                
$4350  A0 4F     LDY #$4F                
$4352  20 91 08  JSR PRINT_ZSTRING_XY    
$4355  20 8A 47  JSR RTC_CONFIG_RELOAD   
$4358  20 60 42  JSR L_4260              
$435B  20 55 42  JSR L_4255              
$435E  60        RTS                     

UTC_EDITOR_CANCEL:
; Cancel path. Restores the pre-edit UTC offset and returns without saving.
; Called/jumped from: $42E6
$435F  AD DB 50  LDA $50DB               
$4362  8D DD 50  STA $50DD               
$4365  AD DC 50  LDA $50DC               
$4368  8D DE 50  STA $50DE               
$436B  60        RTS                     

UTC_ADD_15_MINUTES:
; Adds 15 minutes to the signed UTC offset and applies the editor's legal-range/wrap handling.
; Called/jumped from: $5387, $53B6
$436C  AD DD 50  LDA $50DD               
$436F  8D 46 51  STA $5146               
$4372  AD DE 50  LDA $50DE               
$4375  8D 47 51  STA $5147               
$4378  18        CLC                     
$4379  AD DD 50  LDA $50DD               
$437C  69 0F     ADC #$0F                
$437E  8D DD 50  STA $50DD               
$4381  AD DE 50  LDA $50DE               
$4384  69 00     ADC #$00                
$4386  8D DE 50  STA $50DE               
$4389  10 03     BPL L_438E              
$438B  4C B3 43  JMP L_43B3              

L_438E:
$438E  AD DE 50  LDA $50DE               
$4391  C9 03     CMP #$03                
$4393  B0 03     BCS L_4398              
$4395  4C B3 43  JMP L_43B3              

L_4398:
$4398  F0 03     BEQ L_439D              
$439A  4C A7 43  JMP L_43A7              

L_439D:
$439D  AD DD 50  LDA $50DD               
$43A0  C9 49     CMP #$49                
$43A2  B0 03     BCS L_43A7              
$43A4  4C B3 43  JMP L_43B3              

L_43A7:
; Called/jumped from: $439A
$43A7  AD 46 51  LDA $5146               
$43AA  8D DD 50  STA $50DD               
$43AD  AD 47 51  LDA $5147               
$43B0  8D DE 50  STA $50DE               

L_43B3:
; Called/jumped from: $438B, $4395, $43A4
$43B3  60        RTS                     

UTC_SUB_15_MINUTES:
; Subtracts 15 minutes from the signed UTC offset and applies the editor's legal-range/wrap handling.
; Called/jumped from: $53E9, $5418
$43B4  AD DD 50  LDA $50DD               
$43B7  8D 46 51  STA $5146               
$43BA  AD DE 50  LDA $50DE               
$43BD  8D 47 51  STA $5147               
$43C0  38        SEC                     
$43C1  AD DD 50  LDA $50DD               
$43C4  E9 0F     SBC #$0F                
$43C6  8D DD 50  STA $50DD               
$43C9  AD DE 50  LDA $50DE               
$43CC  E9 00     SBC #$00                
$43CE  8D DE 50  STA $50DE               
$43D1  30 03     BMI L_43D6              
$43D3  4C FE 43  JMP L_43FE              

L_43D6:
$43D6  20 72 44  JSR L_4472              
$43D9  AD 45 51  LDA $5145               
$43DC  C9 02     CMP #$02                
$43DE  B0 03     BCS L_43E3              
$43E0  4C FE 43  JMP L_43FE              

L_43E3:
$43E3  F0 03     BEQ L_43E8              
$43E5  4C F2 43  JMP L_43F2              

L_43E8:
$43E8  AD 44 51  LDA $5144               
$43EB  C9 D1     CMP #$D1                
$43ED  B0 03     BCS L_43F2              
$43EF  4C FE 43  JMP L_43FE              

L_43F2:
; Called/jumped from: $43E5
$43F2  AD 46 51  LDA $5146               
$43F5  8D DD 50  STA $50DD               
$43F8  AD 47 51  LDA $5147               
$43FB  8D DE 50  STA $50DE               

L_43FE:
; Called/jumped from: $43D3, $43E0, $43EF
$43FE  60        RTS                     

L_43FF:
; Called/jumped from: $4305, $4130, $42A6
$43FF  A9 55     LDA #$55                
$4401  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$4404  A9 54     LDA #$54                
$4406  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$4409  A9 43     LDA #$43                
$440B  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$440E  AD DE 50  LDA $50DE               
$4411  10 03     BPL L_4416              
$4413  4C 2A 44  JMP L_442A              

L_4416:
$4416  A9 2B     LDA #$2B                
$4418  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$441B  AD DD 50  LDA $50DD               
$441E  8D 44 51  STA $5144               
$4421  AD DE 50  LDA $50DE               
$4424  8D 45 51  STA $5145               
$4427  4C 32 44  JMP L_4432              

L_442A:
; Called/jumped from: $4413
$442A  A9 2D     LDA #$2D                
$442C  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$442F  20 72 44  JSR L_4472              

L_4432:
; Called/jumped from: $4427
$4432  A9 00     LDA #$00                
$4434  8D 48 51  STA $5148               

L_4437:
; Called/jumped from: $445D
$4437  AD 45 51  LDA $5145               
$443A  F0 03     BEQ L_443F              
$443C  4C 49 44  JMP L_4449              

L_443F:
$443F  AD 44 51  LDA $5144               
$4442  C9 3C     CMP #$3C                
$4444  B0 03     BCS L_4449              
$4446  4C 60 44  JMP L_4460              

L_4449:
; Called/jumped from: $443C
$4449  38        SEC                     
$444A  AD 44 51  LDA $5144               
$444D  E9 3C     SBC #$3C                
$444F  8D 44 51  STA $5144               
$4452  AD 45 51  LDA $5145               
$4455  E9 00     SBC #$00                
$4457  8D 45 51  STA $5145               
$445A  EE 48 51  INC $5148               
$445D  4C 37 44  JMP L_4437              

L_4460:
; Called/jumped from: $4446
$4460  AD 48 51  LDA $5148               
$4463  20 88 44  JSR L_4488              
$4466  A9 3A     LDA #$3A                
$4468  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$446B  AD 44 51  LDA $5144               
$446E  20 88 44  JSR L_4488              
$4471  60        RTS                     

L_4472:
; Called/jumped from: $43D6, $442F, $4D04
$4472  AD DD 50  LDA $50DD               
$4475  49 FF     EOR #$FF                
$4477  18        CLC                     
$4478  69 01     ADC #$01                
$447A  8D 44 51  STA $5144               
$447D  AD DE 50  LDA $50DE               
$4480  49 FF     EOR #$FF                
$4482  69 00     ADC #$00                
$4484  8D 45 51  STA $5145               
$4487  60        RTS                     

L_4488:
; Called/jumped from: $4463, $446E
$4488  8D 49 51  STA $5149               
$448B  A2 00     LDX #$00                

L_448D:
; Called/jumped from: $449E
$448D  AD 49 51  LDA $5149               
$4490  C9 0A     CMP #$0A                
$4492  B0 03     BCS L_4497              
$4494  4C A1 44  JMP L_44A1              

L_4497:
$4497  38        SEC                     
$4498  E9 0A     SBC #$0A                
$449A  8D 49 51  STA $5149               
$449D  E8        INX                     
$449E  4C 8D 44  JMP L_448D              

L_44A1:
; Called/jumped from: $4494
$44A1  8A        TXA                     
$44A2  18        CLC                     
$44A3  69 30     ADC #$30                
$44A5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$44A8  AD 49 51  LDA $5149               
$44AB  18        CLC                     
$44AC  69 30     ADC #$30                
$44AE  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$44B1  60        RTS                     

L_44B2:
; Called/jumped from: $40C1, $4113
$44B2  A9 00     LDA #$00                
$44B4  8D 5D 50  STA $505D               
$44B7  8D 5F 50  STA $505F               
$44BA  8D DD 50  STA $50DD               
$44BD  8D DE 50  STA $50DE               
$44C0  85 90     STA $90                 
$44C2  A9 0E     LDA #$0E                
$44C4  A2 DE     LDX #$DE                
$44C6  A0 4F     LDY #$4F                
$44C8  20 BD FF  JSR $FFBD               
$44CB  A9 02     LDA #$02                
$44CD  AE 5C 50  LDX $505C               
$44D0  A0 02     LDY #$02                
$44D2  20 BA FF  JSR $FFBA               
$44D5  20 C0 FF  JSR $FFC0               
$44D8  A9 00     LDA #$00                
$44DA  85 90     STA $90                 
$44DC  A2 02     LDX #$02                
$44DE  20 C6 FF  JSR $FFC6               
$44E1  90 03     BCC L_44E6              
$44E3  4C 1E 45  JMP L_451E              

L_44E6:
$44E6  A0 00     LDY #$00                

L_44E8:
; Called/jumped from: $44F3
$44E8  20 CF FF  JSR $FFCF                ; KERNAL CHRIN
$44EB  99 DF 50  STA $50DF,Y             
$44EE  C8        INY                     
$44EF  C0 08     CPY #$08                
$44F1  B0 03     BCS L_44F6              
$44F3  4C E8 44  JMP L_44E8              

L_44F6:
$44F6  20 CC FF  JSR $FFCC               
$44F9  A9 02     LDA #$02                
$44FB  20 C3 FF  JSR $FFC3               
$44FE  20 35 45  JSR L_4535              
$4501  20 CD 45  JSR L_45CD              
$4504  90 03     BCC L_4509              
$4506  4C 19 45  JMP L_4519              

L_4509:
$4509  20 8B 45  JSR L_458B              
$450C  B0 03     BCS L_4511              
$450E  4C 1A 45  JMP L_451A              

L_4511:
$4511  A9 01     LDA #$01                
$4513  8D 5F 50  STA $505F               
$4516  4C 2A 46  JMP L_462A              

L_4519:
; Called/jumped from: $452E, $4506
$4519  60        RTS                     

L_451A:
; Called/jumped from: $450E
$451A  20 EE 45  JSR L_45EE              
$451D  60        RTS                     

L_451E:
; Called/jumped from: $44E3
$451E  20 CC FF  JSR $FFCC               
$4521  A9 02     LDA #$02                
$4523  20 C3 FF  JSR $FFC3               
$4526  20 35 45  JSR L_4535              
$4529  20 CD 45  JSR L_45CD              
$452C  90 03     BCC L_4531              
$452E  4C 19 45  JMP L_4519              

L_4531:
$4531  20 EE 45  JSR L_45EE              
$4534  60        RTS                     

L_4535:
; Called/jumped from: $47BD, $470C, $4777, $4760, $4526, $44FE, $461B
$4535  A9 00     LDA #$00                
$4537  8D 8C 50  STA $508C               
$453A  A9 00     LDA #$00                
$453C  A2 00     LDX #$00                
$453E  A0 00     LDY #$00                
$4540  20 BD FF  JSR $FFBD               
$4543  A9 0F     LDA #$0F                
$4545  AE 5C 50  LDX $505C               
$4548  A0 0F     LDY #$0F                
$454A  20 BA FF  JSR $FFBA               
$454D  20 C0 FF  JSR $FFC0               
$4550  A2 0F     LDX #$0F                
$4552  20 C6 FF  JSR $FFC6               
$4555  90 03     BCC L_455A              
$4557  4C 82 45  JMP L_4582              

L_455A:
; Called/jumped from: $4572, $457C
$455A  20 CF FF  JSR $FFCF                ; KERNAL CHRIN
$455D  C9 0D     CMP #$0D                
$455F  D0 03     BNE L_4564              
$4561  4C 7F 45  JMP L_457F              

L_4564:
$4564  C9 0A     CMP #$0A                
$4566  D0 03     BNE L_456B              
$4568  4C 7F 45  JMP L_457F              

L_456B:
$456B  AE 8C 50  LDX $508C               
$456E  E0 26     CPX #$26                
$4570  90 03     BCC L_4575              
$4572  4C 5A 45  JMP L_455A              

L_4575:
$4575  9D 8D 50  STA $508D,X             
$4578  E8        INX                     
$4579  8E 8C 50  STX $508C               
$457C  4C 5A 45  JMP L_455A              

L_457F:
; Called/jumped from: $4561, $4568
$457F  20 CC FF  JSR $FFCC               

L_4582:
; Called/jumped from: $4557
$4582  A9 0F     LDA #$0F                
$4584  20 C3 FF  JSR $FFC3               
$4587  20 CC FF  JSR $FFCC               
$458A  60        RTS                     

L_458B:
; Called/jumped from: $4717, $4763, $4509, $461E
$458B  18        CLC                     
$458C  AD 8C 50  LDA $508C               
$458F  C9 02     CMP #$02                
$4591  B0 03     BCS L_4596              
$4593  4C AB 45  JMP L_45AB              

L_4596:
$4596  AD 8D 50  LDA $508D               
$4599  C9 30     CMP #$30                
$459B  F0 03     BEQ L_45A0              
$459D  4C AB 45  JMP L_45AB              

L_45A0:
$45A0  AD 8E 50  LDA $508E               
$45A3  C9 30     CMP #$30                
$45A5  F0 03     BEQ L_45AA              
$45A7  4C AB 45  JMP L_45AB              

L_45AA:
$45AA  38        SEC                     

L_45AB:
; Called/jumped from: $4593, $459D, $45A7
$45AB  60        RTS                     

L_45AC:
; Called/jumped from: $470F
$45AC  18        CLC                     
$45AD  AD 8C 50  LDA $508C               
$45B0  C9 02     CMP #$02                
$45B2  B0 03     BCS L_45B7              
$45B4  4C CC 45  JMP L_45CC              

L_45B7:
$45B7  AD 8D 50  LDA $508D               
$45BA  C9 30     CMP #$30                
$45BC  F0 03     BEQ L_45C1              
$45BE  4C CC 45  JMP L_45CC              

L_45C1:
$45C1  AD 8E 50  LDA $508E               
$45C4  C9 31     CMP #$31                
$45C6  F0 03     BEQ L_45CB              
$45C8  4C CC 45  JMP L_45CC              

L_45CB:
$45CB  38        SEC                     

L_45CC:
; Called/jumped from: $45B4, $45BE, $45C8
$45CC  60        RTS                     

L_45CD:
; Called/jumped from: $4529, $4501
$45CD  18        CLC                     
$45CE  AD 8C 50  LDA $508C               
$45D1  C9 02     CMP #$02                
$45D3  B0 03     BCS L_45D8              
$45D5  4C ED 45  JMP L_45ED              

L_45D8:
$45D8  AD 8D 50  LDA $508D               
$45DB  C9 36     CMP #$36                
$45DD  F0 03     BEQ L_45E2              
$45DF  4C ED 45  JMP L_45ED              

L_45E2:
$45E2  AD 8E 50  LDA $508E               
$45E5  C9 32     CMP #$32                
$45E7  F0 03     BEQ L_45EC              
$45E9  4C ED 45  JMP L_45ED              

L_45EC:
$45EC  38        SEC                     

L_45ED:
; Called/jumped from: $45D5, $45DF, $45E9
$45ED  60        RTS                     

L_45EE:
; Called/jumped from: $477A, $471F, $476B, $4531, $451A, $4626
$45EE  AD 64 50  LDA $5064               
$45F1  F0 03     BEQ L_45F6              
$45F3  4C 16 46  JMP L_4616              

L_45F6:
$45F6  A9 01     LDA #$01                
$45F8  8D 64 50  STA $5064               
$45FB  AD 8C 50  LDA $508C               
$45FE  8D 65 50  STA $5065               
$4601  AA        TAX                     
$4602  D0 03     BNE L_4607              
$4604  4C 16 46  JMP L_4616              

L_4607:
$4607  A0 00     LDY #$00                

L_4609:
; Called/jumped from: $4613
$4609  B9 8D 50  LDA $508D,Y             
$460C  99 66 50  STA $5066,Y             
$460F  C8        INY                     
$4610  CA        DEX                     
$4611  F0 03     BEQ L_4616              
$4613  4C 09 46  JMP L_4609              

L_4616:
; Called/jumped from: $45F3, $4604
$4616  60        RTS                     
$4617  20 35 45 60                                      .byte $20,$35,$45,$60

L_461B:
; Called/jumped from: $4116
$461B  20 35 45  JSR L_4535              
$461E  20 8B 45  JSR L_458B              
$4621  90 03     BCC L_4626              
$4623  4C 29 46  JMP L_4629              

L_4626:
$4626  20 EE 45  JSR L_45EE              

L_4629:
; Called/jumped from: $4623
$4629  60        RTS                     

L_462A:
; Called/jumped from: $4516
$462A  AD DF 50  LDA $50DF               
$462D  C9 52     CMP #$52                
$462F  F0 03     BEQ L_4634              
$4631  4C 8B 46  JMP L_468B              

L_4634:
$4634  AD E0 50  LDA $50E0               
$4637  C9 54     CMP #$54                
$4639  F0 03     BEQ L_463E              
$463B  4C 8B 46  JMP L_468B              

L_463E:
$463E  AD E1 50  LDA $50E1               
$4641  C9 43     CMP #$43                
$4643  F0 03     BEQ L_4648              
$4645  4C 8B 46  JMP L_468B              

L_4648:
$4648  AD E2 50  LDA $50E2               
$464B  C9 49     CMP #$49                
$464D  F0 03     BEQ L_4652              
$464F  4C 8B 46  JMP L_468B              

L_4652:
$4652  AD E3 50  LDA $50E3               
$4655  C9 01     CMP #$01                
$4657  F0 03     BEQ L_465C              
$4659  4C 8B 46  JMP L_468B              

L_465C:
$465C  AD DF 50  LDA $50DF               
$465F  4D E0 50  EOR $50E0               
$4662  4D E1 50  EOR $50E1               
$4665  4D E2 50  EOR $50E2               
$4668  4D E3 50  EOR $50E3               
$466B  4D E4 50  EOR $50E4               
$466E  4D E5 50  EOR $50E5               
$4671  CD E6 50  CMP $50E6               
$4674  F0 03     BEQ L_4679              
$4676  4C 8B 46  JMP L_468B              

L_4679:
$4679  AD E4 50  LDA $50E4               
$467C  8D DD 50  STA $50DD               
$467F  AD E5 50  LDA $50E5               
$4682  8D DE 50  STA $50DE               
$4685  A9 01     LDA #$01                
$4687  8D 5D 50  STA $505D               
$468A  60        RTS                     

L_468B:
; Called/jumped from: $4631, $463B, $4645, $464F, $4659, $4676
$468B  A9 00     LDA #$00                
$468D  8D 5D 50  STA $505D               
$4690  60        RTS                     

L_4691:
; Called/jumped from: $46E6
$4691  A9 52     LDA #$52                
$4693  8D DF 50  STA $50DF               
$4696  A9 54     LDA #$54                
$4698  8D E0 50  STA $50E0               
$469B  A9 43     LDA #$43                
$469D  8D E1 50  STA $50E1               
$46A0  A9 49     LDA #$49                
$46A2  8D E2 50  STA $50E2               
$46A5  A9 01     LDA #$01                
$46A7  8D E3 50  STA $50E3               
$46AA  AD DD 50  LDA $50DD               
$46AD  8D E4 50  STA $50E4               
$46B0  AD DE 50  LDA $50DE               
$46B3  8D E5 50  STA $50E5               
$46B6  AD DF 50  LDA $50DF               
$46B9  4D E0 50  EOR $50E0               
$46BC  4D E1 50  EOR $50E1               
$46BF  4D E2 50  EOR $50E2               
$46C2  4D E3 50  EOR $50E3               
$46C5  4D E4 50  EOR $50E4               
$46C8  4D E5 50  EOR $50E5               
$46CB  8D E6 50  STA $50E6               
$46CE  60        RTS                     

RTC_CONFIG_SAVE:
; Persists the current UTC offset to the RTC CONFIG sequential file, including file creation/replacement and DOS error handling.
; Called/jumped from: $431F, $40D9
$46CF  A9 00     LDA #$00                
$46D1  8D 5E 50  STA $505E               
$46D4  8D 64 50  STA $5064               
$46D7  8D 65 50  STA $5065               
$46DA  AD DD 50  LDA $50DD               
$46DD  8D 60 50  STA $5060               
$46E0  AD DE 50  LDA $50DE               
$46E3  8D 61 50  STA $5061               
$46E6  20 91 46  JSR L_4691              
$46E9  AD 5F 50  LDA $505F               
$46EC  D0 03     BNE L_46F1              
$46EE  4C 28 47  JMP L_4728              

L_46F1:
$46F1  A9 0C     LDA #$0C                
$46F3  A2 EC     LDX #$EC                
$46F5  A0 4F     LDY #$4F                
$46F7  20 BD FF  JSR $FFBD               
$46FA  A9 0F     LDA #$0F                
$46FC  AE 5C 50  LDX $505C               
$46FF  A0 0F     LDY #$0F                
$4701  20 BA FF  JSR $FFBA               
$4704  20 C0 FF  JSR $FFC0               
$4707  A9 0F     LDA #$0F                
$4709  20 C3 FF  JSR $FFC3               
$470C  20 35 45  JSR L_4535              
$470F  20 AC 45  JSR L_45AC              
$4712  90 03     BCC L_4717              
$4714  4C 23 47  JMP L_4723              

L_4717:
$4717  20 8B 45  JSR L_458B              
$471A  90 03     BCC L_471F              
$471C  4C 23 47  JMP L_4723              

L_471F:
$471F  20 EE 45  JSR L_45EE              
$4722  60        RTS                     

L_4723:
; Called/jumped from: $4714, $471C
$4723  A9 00     LDA #$00                
$4725  8D 5F 50  STA $505F               

L_4728:
; Called/jumped from: $46EE
$4728  A9 0E     LDA #$0E                
$472A  A2 F8     LDX #$F8                
$472C  A0 4F     LDY #$4F                
$472E  20 BD FF  JSR $FFBD               
$4731  A9 02     LDA #$02                
$4733  AE 5C 50  LDX $505C               
$4736  A0 02     LDY #$02                
$4738  20 BA FF  JSR $FFBA               
$473B  20 C0 FF  JSR $FFC0               
$473E  A2 02     LDX #$02                
$4740  20 C9 FF  JSR $FFC9               
$4743  90 03     BCC L_4748              
$4745  4C 6F 47  JMP L_476F              

L_4748:
$4748  A0 00     LDY #$00                

L_474A:
; Called/jumped from: $4755
$474A  B9 DF 50  LDA $50DF,Y             
$474D  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$4750  C8        INY                     
$4751  C0 08     CPY #$08                
$4753  B0 03     BCS L_4758              
$4755  4C 4A 47  JMP L_474A              

L_4758:
$4758  20 CC FF  JSR $FFCC               
$475B  A9 02     LDA #$02                
$475D  20 C3 FF  JSR $FFC3               
$4760  20 35 45  JSR L_4535              
$4763  20 8B 45  JSR L_458B              
$4766  90 03     BCC L_476B              
$4768  4C 7E 47  JMP L_477E              

L_476B:
$476B  20 EE 45  JSR L_45EE              
$476E  60        RTS                     

L_476F:
; Called/jumped from: $4745
$476F  20 CC FF  JSR $FFCC               
$4772  A9 02     LDA #$02                
$4774  20 C3 FF  JSR $FFC3               
$4777  20 35 45  JSR L_4535              
$477A  20 EE 45  JSR L_45EE              
$477D  60        RTS                     

L_477E:
; Called/jumped from: $4768
$477E  A9 01     LDA #$01                
$4780  8D 5E 50  STA $505E               
$4783  8D 5F 50  STA $505F               
$4786  8D 5D 50  STA $505D               
$4789  60        RTS                     

RTC_CONFIG_RELOAD:
; Reloads/parses RTC CONFIG and restores the persisted UTC offset.
; Called/jumped from: $4355
$478A  A9 0F     LDA #$0F                
$478C  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$478F  A2 0F     LDX #$0F                
$4791  A0 01     LDY #$01                
$4793  20 73 08  JSR SET_CURSOR          
$4796  AD 64 50  LDA $5064               
$4799  D0 03     BNE L_479E              
$479B  4C BD 47  JMP L_47BD              

L_479E:
$479E  AD 65 50  LDA $5065               
$47A1  D0 03     BNE L_47A6              
$47A3  4C BD 47  JMP L_47BD              

L_47A6:
$47A6  A0 00     LDY #$00                

L_47A8:
; Called/jumped from: $47B9
$47A8  CC 65 50  CPY $5065               
$47AB  90 03     BCC L_47B0              
$47AD  4C BC 47  JMP L_47BC              

L_47B0:
$47B0  B9 66 50  LDA $5066,Y             
$47B3  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$47B6  C8        INY                     
$47B7  F0 03     BEQ L_47BC              
$47B9  4C A8 47  JMP L_47A8              

L_47BC:
; Called/jumped from: $47AD
$47BC  60        RTS                     

L_47BD:
; Called/jumped from: $479B, $47A3
$47BD  20 35 45  JSR L_4535              
$47C0  AD 8C 50  LDA $508C               
$47C3  D0 03     BNE L_47C8              
$47C5  4C DE 47  JMP L_47DE              

L_47C8:
$47C8  A0 00     LDY #$00                

L_47CA:
; Called/jumped from: $47DB
$47CA  CC 8C 50  CPY $508C               
$47CD  90 03     BCC L_47D2              
$47CF  4C DE 47  JMP L_47DE              

L_47D2:
$47D2  B9 8D 50  LDA $508D,Y             
$47D5  20 D2 FF  JSR $FFD2                ; KERNAL CHROUT
$47D8  C8        INY                     
$47D9  F0 03     BEQ L_47DE              
$47DB  4C CA 47  JMP L_47CA              

L_47DE:
; Called/jumped from: $47C5, $47CF
$47DE  60        RTS                     

L_47DF:
; Called/jumped from: $40F1, $4213
$47DF  A9 00     LDA #$00                
$47E1  8D E7 50  STA $50E7               
$47E4  20 FE 47  JSR L_47FE              
$47E7  AD E7 50  LDA $50E7               
$47EA  D0 03     BNE L_47EF              
$47EC  4C FD 47  JMP L_47FD              

L_47EF:
$47EF  20 95 4A  JSR L_4A95              
$47F2  AD E7 50  LDA $50E7               
$47F5  D0 03     BNE L_47FA              
$47F7  4C FD 47  JMP L_47FD              

L_47FA:
$47FA  20 D1 4C  JSR L_4CD1              

L_47FD:
; Called/jumped from: $47EC, $47F7
$47FD  60        RTS                     

L_47FE:
; Called/jumped from: $47E4
$47FE  A9 00     LDA #$00                
$4800  8D E7 50  STA $50E7               
$4803  8D E9 50  STA $50E9               
$4806  20 44 48  JSR L_4844              
$4809  AD EB 50  LDA $50EB               
$480C  D0 03     BNE L_4811              
$480E  4C 43 48  JMP L_4843              

L_4811:
$4811  20 9B 48  JSR L_489B              
$4814  AD EB 50  LDA $50EB               
$4817  D0 03     BNE L_481C              
$4819  4C 40 48  JMP L_4840              

L_481C:
$481C  A2 78     LDX #$78                

L_481E:
; Called/jumped from: $4835
$481E  8E EA 50  STX $50EA               
$4821  20 CC 48  JSR L_48CC              
$4824  AD E7 50  LDA $50E7               
$4827  F0 03     BEQ L_482C              
$4829  4C 3B 48  JMP L_483B              

L_482C:
$482C  20 85 4A  JSR L_4A85              
$482F  AE EA 50  LDX $50EA               
$4832  CA        DEX                     
$4833  F0 03     BEQ L_4838              
$4835  4C 1E 48  JMP L_481E              

L_4838:
$4838  4C 40 48  JMP L_4840              

L_483B:
; Called/jumped from: $4829
$483B  A9 01     LDA #$01                
$483D  8D E7 50  STA $50E7               

L_4840:
; Called/jumped from: $4819, $4838
$4840  20 4F 49  JSR L_494F              

L_4843:
; Called/jumped from: $480E
$4843  60        RTS                     

L_4844:
; Called/jumped from: $4806
$4844  20 7E 49  JSR L_497E              
$4847  AD EB 50  LDA $50EB               
$484A  D0 03     BNE L_484F              
$484C  4C 9A 48  JMP L_489A              

L_484F:
$484F  A9 03     LDA #$03                
$4851  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$4854  A9 08     LDA #$08                
$4856  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$4859  A9 7B     LDA #$7B                
$485B  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$485E  A9 00     LDA #$00                
$4860  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$4863  A0 00     LDY #$00                

L_4865:
; Called/jumped from: $4873
$4865  B9 43 50  LDA $5043,Y             
$4868  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$486B  D0 03     BNE L_4870              
$486D  4C 76 48  JMP L_4876              

L_4870:
$4870  C8        INY                     
$4871  F0 03     BEQ L_4876              
$4873  4C 65 48  JMP L_4865              

L_4876:
; Called/jumped from: $486D
$4876  20 D2 49  JSR L_49D2              
$4879  AD EB 50  LDA $50EB               
$487C  D0 03     BNE L_4881              
$487E  4C 9A 48  JMP L_489A              

L_4881:
$4881  AD EC 50  LDA $50EC               
$4884  D0 03     BNE L_4889              
$4886  4C 95 48  JMP L_4895              

L_4889:
$4889  AD F0 50  LDA $50F0               
$488C  8D E8 50  STA $50E8               
$488F  A9 01     LDA #$01                
$4891  8D E9 50  STA $50E9               
$4894  60        RTS                     

L_4895:
; Called/jumped from: $4886
$4895  A9 00     LDA #$00                
$4897  8D EB 50  STA $50EB               

L_489A:
; Called/jumped from: $484C, $487E
$489A  60        RTS                     

L_489B:
; Called/jumped from: $4811
$489B  20 7E 49  JSR L_497E              
$489E  AD EB 50  LDA $50EB               
$48A1  D0 03     BNE L_48A6              
$48A3  4C CB 48  JMP L_48CB              

L_48A6:
$48A6  A9 03     LDA #$03                
$48A8  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48AB  A9 11     LDA #$11                
$48AD  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48B0  AD E8 50  LDA $50E8               
$48B3  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48B6  A9 23     LDA #$23                
$48B8  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48BB  A2 2F     LDX #$2F                
$48BD  A9 00     LDA #$00                

L_48BF:
; Called/jumped from: $48C5
$48BF  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48C2  CA        DEX                     
$48C3  F0 03     BEQ L_48C8              
$48C5  4C BF 48  JMP L_48BF              

L_48C8:
$48C8  20 D2 49  JSR L_49D2              

L_48CB:
; Called/jumped from: $48A3
$48CB  60        RTS                     

L_48CC:
; Called/jumped from: $4821
$48CC  A9 00     LDA #$00                
$48CE  8D E7 50  STA $50E7               
$48D1  20 7E 49  JSR L_497E              
$48D4  AD EB 50  LDA $50EB               
$48D7  D0 03     BNE L_48DC              
$48D9  4C 4E 49  JMP L_494E              

L_48DC:
$48DC  A9 03     LDA #$03                
$48DE  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48E1  A9 10     LDA #$10                
$48E3  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48E6  AD E8 50  LDA $50E8               
$48E9  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48EC  A9 30     LDA #$30                
$48EE  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48F1  A9 00     LDA #$00                
$48F3  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$48F6  20 D2 49  JSR L_49D2              
$48F9  AD EB 50  LDA $50EB               
$48FC  D0 03     BNE L_4901              
$48FE  4C 4E 49  JMP L_494E              

L_4901:
$4901  AD EC 50  LDA $50EC               
$4904  C9 32     CMP #$32                
$4906  B0 03     BCS L_490B              
$4908  4C 4E 49  JMP L_494E              

L_490B:
$490B  AD F0 50  LDA $50F0               
$490E  C9 30     CMP #$30                
$4910  B0 03     BCS L_4915              
$4912  4C 4E 49  JMP L_494E              

L_4915:
$4915  AD F1 50  LDA $50F1               
$4918  F0 03     BEQ L_491D              
$491A  4C 4E 49  JMP L_494E              

L_491D:
$491D  AD F2 50  LDA $50F2               
$4920  29 07     AND #$07                
$4922  C9 04     CMP #$04                
$4924  F0 03     BEQ L_4929              
$4926  4C 4E 49  JMP L_494E              

L_4929:
$4929  AD F3 50  LDA $50F3               
$492C  D0 03     BNE L_4931              
$492E  4C 4E 49  JMP L_494E              

L_4931:
$4931  C9 10     CMP #$10                
$4933  90 03     BCC L_4938              
$4935  4C 4E 49  JMP L_494E              

L_4938:
$4938  AD 1A 51  LDA $511A               
$493B  0D 1B 51  ORA $511B               
$493E  0D 1C 51  ORA $511C               
$4941  0D 1D 51  ORA $511D               
$4944  D0 03     BNE L_4949              
$4946  4C 4E 49  JMP L_494E              

L_4949:
$4949  A9 01     LDA #$01                
$494B  8D E7 50  STA $50E7               

L_494E:
; Called/jumped from: $48D9, $48FE, $4908, $4912, $491A, $4926, $492E, $4935, $4946
$494E  60        RTS                     

L_494F:
; Called/jumped from: $4840
$494F  AD E9 50  LDA $50E9               
$4952  D0 03     BNE L_4957              
$4954  4C 7D 49  JMP L_497D              

L_4957:
$4957  20 7E 49  JSR L_497E              
$495A  AD EB 50  LDA $50EB               
$495D  D0 03     BNE L_4962              
$495F  4C 75 49  JMP L_4975              

L_4962:
$4962  A9 03     LDA #$03                
$4964  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$4967  A9 09     LDA #$09                
$4969  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$496C  AD E8 50  LDA $50E8               
$496F  8D 1D DF  STA $DF1D                ; Ultimate command interface data
$4972  20 D2 49  JSR L_49D2              

L_4975:
; Called/jumped from: $495F
$4975  A9 00     LDA #$00                
$4977  8D E8 50  STA $50E8               
$497A  8D E9 50  STA $50E9               

L_497D:
; Called/jumped from: $4954
$497D  60        RTS                     

L_497E:
; Called/jumped from: $4844, $489B, $48D1, $4957
$497E  A9 00     LDA #$00                
$4980  8D EB 50  STA $50EB               
$4983  8D EC 50  STA $50EC               
$4986  8D ED 50  STA $50ED               
$4989  AD 1D DF  LDA $DF1D                ; Ultimate command interface data
$498C  29 7F     AND #$7F                
$498E  C9 49     CMP #$49                
$4990  F0 03     BEQ L_4995              
$4992  4C B1 49  JMP L_49B1              

L_4995:
$4995  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$4998  29 30     AND #$30                
$499A  D0 03     BNE L_499F              
$499C  4C AC 49  JMP L_49AC              

L_499F:
$499F  A9 04     LDA #$04                
$49A1  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$49A4  20 B2 49  JSR ULTIMATE_WAIT_READY_60JIFFY
$49A7  90 03     BCC L_49AC              
$49A9  4C B1 49  JMP L_49B1              

L_49AC:
; Called/jumped from: $499C
$49AC  A9 01     LDA #$01                
$49AE  8D EB 50  STA $50EB               

L_49B1:
; Called/jumped from: $4992, $49A9
$49B1  60        RTS                     

ULTIMATE_WAIT_READY_60JIFFY:
; Ultimate-interface wait helper using the jiffy clock as a bounded timeout.
; Called/jumped from: $49A4, $4A53
$49B2  A5 A2     LDA $A2                  ; jiffy clock low byte
$49B4  8D EE 50  STA $50EE               

L_49B7:
; Called/jumped from: $49CB
$49B7  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$49BA  29 30     AND #$30                
$49BC  D0 03     BNE L_49C1              
$49BE  4C D0 49  JMP L_49D0              

L_49C1:
$49C1  A5 A2     LDA $A2                  ; jiffy clock low byte
$49C3  38        SEC                     
$49C4  ED EE 50  SBC $50EE               
$49C7  C9 3C     CMP #$3C                
$49C9  B0 03     BCS L_49CE              
$49CB  4C B7 49  JMP L_49B7              

L_49CE:
$49CE  38        SEC                     
$49CF  60        RTS                     

L_49D0:
; Called/jumped from: $49BE
$49D0  18        CLC                     
$49D1  60        RTS                     

L_49D2:
; Called/jumped from: $4876, $48C8, $48F6, $4972
$49D2  A9 00     LDA #$00                
$49D4  8D EC 50  STA $50EC               
$49D7  8D ED 50  STA $50ED               
$49DA  A9 01     LDA #$01                
$49DC  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$49DF  A5 A2     LDA $A2                  ; jiffy clock low byte
$49E1  8D EE 50  STA $50EE               

L_49E4:
; Called/jumped from: $49FD
$49E4  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$49E7  8D EF 50  STA $50EF               
$49EA  29 30     AND #$30                
$49EC  C9 20     CMP #$20                
$49EE  90 03     BCC L_49F3              
$49F0  4C 0B 4A  JMP L_4A0B              

L_49F3:
$49F3  A5 A2     LDA $A2                  ; jiffy clock low byte
$49F5  38        SEC                     
$49F6  ED EE 50  SBC $50EE               
$49F9  C9 78     CMP #$78                
$49FB  B0 03     BCS L_4A00              
$49FD  4C E4 49  JMP L_49E4              

L_4A00:
$4A00  A9 04     LDA #$04                
$4A02  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$4A05  A9 00     LDA #$00                
$4A07  8D EB 50  STA $50EB               
$4A0A  60        RTS                     

L_4A0B:
; Called/jumped from: $49F0, $4A22, $4A2B, $4A42, $4A4B
$4A0B  AD 1C DF  LDA $DF1C                ; Ultimate command interface status/control
$4A0E  8D EF 50  STA $50EF               
$4A11  29 80     AND #$80                
$4A13  D0 03     BNE L_4A18              
$4A15  4C 2E 4A  JMP L_4A2E              

L_4A18:
$4A18  AD 1E DF  LDA $DF1E               
$4A1B  AE EC 50  LDX $50EC               
$4A1E  E0 40     CPX #$40                
$4A20  90 03     BCC L_4A25              
$4A22  4C 0B 4A  JMP L_4A0B              

L_4A25:
$4A25  9D F0 50  STA $50F0,X             
$4A28  EE EC 50  INC $50EC               
$4A2B  4C 0B 4A  JMP L_4A0B              

L_4A2E:
; Called/jumped from: $4A15
$4A2E  AD EF 50  LDA $50EF               
$4A31  29 40     AND #$40                
$4A33  D0 03     BNE L_4A38              
$4A35  4C 4E 4A  JMP L_4A4E              

L_4A38:
$4A38  AD 1F DF  LDA $DF1F               
$4A3B  AE ED 50  LDX $50ED               
$4A3E  E0 08     CPX #$08                
$4A40  90 03     BCC L_4A45              
$4A42  4C 0B 4A  JMP L_4A0B              

L_4A45:
$4A45  9D 30 51  STA $5130,X             
$4A48  EE ED 50  INC $50ED               
$4A4B  4C 0B 4A  JMP L_4A0B              

L_4A4E:
; Called/jumped from: $4A35
$4A4E  A9 02     LDA #$02                
$4A50  8D 1C DF  STA $DF1C                ; Ultimate command interface status/control
$4A53  20 B2 49  JSR ULTIMATE_WAIT_READY_60JIFFY
$4A56  90 03     BCC L_4A5B              
$4A58  4C 7F 4A  JMP L_4A7F              

L_4A5B:
$4A5B  AD ED 50  LDA $50ED               
$4A5E  C9 02     CMP #$02                
$4A60  B0 03     BCS L_4A65              
$4A62  4C 7F 4A  JMP L_4A7F              

L_4A65:
$4A65  AD 30 51  LDA $5130               
$4A68  C9 30     CMP #$30                
$4A6A  F0 03     BEQ L_4A6F              
$4A6C  4C 7F 4A  JMP L_4A7F              

L_4A6F:
$4A6F  AD 31 51  LDA $5131               
$4A72  C9 30     CMP #$30                
$4A74  F0 03     BEQ L_4A79              
$4A76  4C 7F 4A  JMP L_4A7F              

L_4A79:
$4A79  A9 01     LDA #$01                
$4A7B  8D EB 50  STA $50EB               
$4A7E  60        RTS                     

L_4A7F:
; Called/jumped from: $4A58, $4A62, $4A6C, $4A76
$4A7F  A9 00     LDA #$00                
$4A81  8D EB 50  STA $50EB               
$4A84  60        RTS                     

L_4A85:
; Called/jumped from: $482C
$4A85  A5 A2     LDA $A2                  ; jiffy clock low byte
$4A87  8D 4B 51  STA $514B               

L_4A8A:
; Called/jumped from: $4A91
$4A8A  A5 A2     LDA $A2                  ; jiffy clock low byte
$4A8C  CD 4B 51  CMP $514B               
$4A8F  D0 03     BNE L_4A94              
$4A91  4C 8A 4A  JMP L_4A8A              

L_4A94:
$4A94  60        RTS                     

L_4A95:
; Called/jumped from: $47EF
$4A95  A9 00     LDA #$00                
$4A97  8D E7 50  STA $50E7               
$4A9A  38        SEC                     
$4A9B  AD 1D 51  LDA $511D               
$4A9E  E9 00     SBC #$00                
$4AA0  8D 38 51  STA $5138               
$4AA3  AD 1C 51  LDA $511C               
$4AA6  E9 C2     SBC #$C2                
$4AA8  8D 39 51  STA $5139               
$4AAB  AD 1B 51  LDA $511B               
$4AAE  E9 17     SBC #$17                
$4AB0  8D 3A 51  STA $513A               
$4AB3  AD 1A 51  LDA $511A               
$4AB6  E9 BC     SBC #$BC                
$4AB8  8D 3B 51  STA $513B               
$4ABB  A9 00     LDA #$00                
$4ABD  8D 3C 51  STA $513C               
$4AC0  8D 3D 51  STA $513D               
$4AC3  A9 06     LDA #$06                
$4AC5  8D E8 3C  STA $3CE8               

L_4AC8:
; Called/jumped from: $4AE5, $4AED
$4AC8  20 A3 4B  JSR L_4BA3              
$4ACB  B0 03     BCS L_4AD0              
$4ACD  4C F0 4A  JMP L_4AF0              

L_4AD0:
$4AD0  EE 3C 51  INC $513C               
$4AD3  F0 03     BEQ L_4AD8              
$4AD5  4C DB 4A  JMP L_4ADB              

L_4AD8:
$4AD8  EE 3D 51  INC $513D               

L_4ADB:
; Called/jumped from: $4AD5
$4ADB  EE E8 3C  INC $3CE8               
$4ADE  AD E8 3C  LDA $3CE8               
$4AE1  C9 07     CMP #$07                
$4AE3  B0 03     BCS L_4AE8              
$4AE5  4C C8 4A  JMP L_4AC8              

L_4AE8:
$4AE8  A9 00     LDA #$00                
$4AEA  8D E8 3C  STA $3CE8               
$4AED  4C C8 4A  JMP L_4AC8              

L_4AF0:
; Called/jumped from: $4ACD
$4AF0  AD 3C 51  LDA $513C               
$4AF3  8D 3E 51  STA $513E               
$4AF6  AD 3D 51  LDA $513D               
$4AF9  8D 3F 51  STA $513F               
$4AFC  A9 00     LDA #$00                
$4AFE  8D E9 3C  STA $3CE9               

L_4B01:
; Called/jumped from: $4B37
$4B01  AD E9 3C  LDA $3CE9               
$4B04  29 03     AND #$03                
$4B06  F0 03     BEQ L_4B0B              
$4B08  4C 18 4B  JMP L_4B18              

L_4B0B:
$4B0B  A9 6E     LDA #$6E                
$4B0D  8D 40 51  STA $5140               
$4B10  A9 01     LDA #$01                
$4B12  8D 41 51  STA $5141               
$4B15  4C 22 4B  JMP L_4B22              

L_4B18:
; Called/jumped from: $4B08
$4B18  A9 6D     LDA #$6D                
$4B1A  8D 40 51  STA $5140               
$4B1D  A9 01     LDA #$01                
$4B1F  8D 41 51  STA $5141               

L_4B22:
; Called/jumped from: $4B15
$4B22  20 7E 4C  JSR L_4C7E              
$4B25  B0 03     BCS L_4B2A              
$4B27  4C 3D 4B  JMP L_4B3D              

L_4B2A:
$4B2A  20 9D 4C  JSR L_4C9D              
$4B2D  EE E9 3C  INC $3CE9               
$4B30  AD E9 3C  LDA $3CE9               
$4B33  C9 64     CMP #$64                
$4B35  B0 03     BCS L_4B3A              
$4B37  4C 01 4B  JMP L_4B01              

L_4B3A:
$4B3A  4C A2 4B  JMP L_4BA2              

L_4B3D:
; Called/jumped from: $4B27
$4B3D  A9 01     LDA #$01                
$4B3F  8D EA 3C  STA $3CEA               

L_4B42:
; Called/jumped from: $4B62
$4B42  20 B1 4C  JSR L_4CB1              
$4B45  8D 40 51  STA $5140               
$4B48  A9 00     LDA #$00                
$4B4A  8D 41 51  STA $5141               
$4B4D  20 7E 4C  JSR L_4C7E              
$4B50  B0 03     BCS L_4B55              
$4B52  4C 68 4B  JMP L_4B68              

L_4B55:
$4B55  20 9D 4C  JSR L_4C9D              
$4B58  EE EA 3C  INC $3CEA               
$4B5B  AD EA 3C  LDA $3CEA               
$4B5E  C9 0D     CMP #$0D                
$4B60  B0 03     BCS L_4B65              
$4B62  4C 42 4B  JMP L_4B42              

L_4B65:
$4B65  4C A2 4B  JMP L_4BA2              

L_4B68:
; Called/jumped from: $4B52
$4B68  AD 3E 51  LDA $513E               
$4B6B  18        CLC                     
$4B6C  69 01     ADC #$01                
$4B6E  8D EB 3C  STA $3CEB               
$4B71  A9 00     LDA #$00                
$4B73  8D EC 3C  STA $3CEC               

L_4B76:
; Called/jumped from: $4B81
$4B76  20 F8 4B  JSR L_4BF8              
$4B79  B0 03     BCS L_4B7E              
$4B7B  4C 84 4B  JMP L_4B84              

L_4B7E:
$4B7E  EE EC 3C  INC $3CEC               
$4B81  4C 76 4B  JMP L_4B76              

L_4B84:
; Called/jumped from: $4B7B
$4B84  A9 00     LDA #$00                
$4B86  8D ED 3C  STA $3CED               

L_4B89:
; Called/jumped from: $4B94
$4B89  20 41 4C  JSR L_4C41              
$4B8C  B0 03     BCS L_4B91              
$4B8E  4C 97 4B  JMP L_4B97              

L_4B91:
$4B91  EE ED 3C  INC $3CED               
$4B94  4C 89 4B  JMP L_4B89              

L_4B97:
; Called/jumped from: $4B8E
$4B97  AD 38 51  LDA $5138               
$4B9A  8D EE 3C  STA $3CEE               
$4B9D  A9 01     LDA #$01                
$4B9F  8D E7 50  STA $50E7               

L_4BA2:
; Called/jumped from: $4B3A, $4B65
$4BA2  60        RTS                     

L_4BA3:
; Called/jumped from: $4AC8
$4BA3  AD 3B 51  LDA $513B               
$4BA6  F0 03     BEQ L_4BAB              
$4BA8  4C D3 4B  JMP L_4BD3              

L_4BAB:
$4BAB  AD 3A 51  LDA $513A               
$4BAE  C9 01     CMP #$01                
$4BB0  B0 03     BCS L_4BB5              
$4BB2  4C F6 4B  JMP L_4BF6              

L_4BB5:
$4BB5  F0 03     BEQ L_4BBA              
$4BB7  4C D3 4B  JMP L_4BD3              

L_4BBA:
$4BBA  AD 39 51  LDA $5139               
$4BBD  C9 51     CMP #$51                
$4BBF  B0 03     BCS L_4BC4              
$4BC1  4C F6 4B  JMP L_4BF6              

L_4BC4:
$4BC4  F0 03     BEQ L_4BC9              
$4BC6  4C D3 4B  JMP L_4BD3              

L_4BC9:
$4BC9  AD 38 51  LDA $5138               
$4BCC  C9 80     CMP #$80                
$4BCE  B0 03     BCS L_4BD3              
$4BD0  4C F6 4B  JMP L_4BF6              

L_4BD3:
; Called/jumped from: $4BA8, $4BB7, $4BC6
$4BD3  38        SEC                     
$4BD4  AD 38 51  LDA $5138               
$4BD7  E9 80     SBC #$80                
$4BD9  8D 38 51  STA $5138               
$4BDC  AD 39 51  LDA $5139               
$4BDF  E9 51     SBC #$51                
$4BE1  8D 39 51  STA $5139               
$4BE4  AD 3A 51  LDA $513A               
$4BE7  E9 01     SBC #$01                
$4BE9  8D 3A 51  STA $513A               
$4BEC  AD 3B 51  LDA $513B               
$4BEF  E9 00     SBC #$00                
$4BF1  8D 3B 51  STA $513B               
$4BF4  38        SEC                     
$4BF5  60        RTS                     

L_4BF6:
; Called/jumped from: $4BB2, $4BC1, $4BD0
$4BF6  18        CLC                     
$4BF7  60        RTS                     

L_4BF8:
; Called/jumped from: $4B76
$4BF8  AD 3B 51  LDA $513B               
$4BFB  0D 3A 51  ORA $513A               
$4BFE  F0 03     BEQ L_4C03              
$4C00  4C 1C 4C  JMP L_4C1C              

L_4C03:
$4C03  AD 39 51  LDA $5139               
$4C06  C9 0E     CMP #$0E                
$4C08  B0 03     BCS L_4C0D              
$4C0A  4C 3F 4C  JMP L_4C3F              

L_4C0D:
$4C0D  F0 03     BEQ L_4C12              
$4C0F  4C 1C 4C  JMP L_4C1C              

L_4C12:
$4C12  AD 38 51  LDA $5138               
$4C15  C9 10     CMP #$10                
$4C17  B0 03     BCS L_4C1C              
$4C19  4C 3F 4C  JMP L_4C3F              

L_4C1C:
; Called/jumped from: $4C00, $4C0F
$4C1C  38        SEC                     
$4C1D  AD 38 51  LDA $5138               
$4C20  E9 10     SBC #$10                
$4C22  8D 38 51  STA $5138               
$4C25  AD 39 51  LDA $5139               
$4C28  E9 0E     SBC #$0E                
$4C2A  8D 39 51  STA $5139               
$4C2D  AD 3A 51  LDA $513A               
$4C30  E9 00     SBC #$00                
$4C32  8D 3A 51  STA $513A               
$4C35  AD 3B 51  LDA $513B               
$4C38  E9 00     SBC #$00                
$4C3A  8D 3B 51  STA $513B               
$4C3D  38        SEC                     
$4C3E  60        RTS                     

L_4C3F:
; Called/jumped from: $4C0A, $4C19
$4C3F  18        CLC                     
$4C40  60        RTS                     

L_4C41:
; Called/jumped from: $4B89
$4C41  AD 3B 51  LDA $513B               
$4C44  0D 3A 51  ORA $513A               
$4C47  0D 39 51  ORA $5139               
$4C4A  F0 03     BEQ L_4C4F              
$4C4C  4C 59 4C  JMP L_4C59              

L_4C4F:
$4C4F  AD 38 51  LDA $5138               
$4C52  C9 3C     CMP #$3C                
$4C54  B0 03     BCS L_4C59              
$4C56  4C 7C 4C  JMP L_4C7C              

L_4C59:
; Called/jumped from: $4C4C
$4C59  38        SEC                     
$4C5A  AD 38 51  LDA $5138               
$4C5D  E9 3C     SBC #$3C                
$4C5F  8D 38 51  STA $5138               
$4C62  AD 39 51  LDA $5139               
$4C65  E9 00     SBC #$00                
$4C67  8D 39 51  STA $5139               
$4C6A  AD 3A 51  LDA $513A               
$4C6D  E9 00     SBC #$00                
$4C6F  8D 3A 51  STA $513A               
$4C72  AD 3B 51  LDA $513B               
$4C75  E9 00     SBC #$00                
$4C77  8D 3B 51  STA $513B               
$4C7A  38        SEC                     
$4C7B  60        RTS                     

L_4C7C:
; Called/jumped from: $4C56
$4C7C  18        CLC                     
$4C7D  60        RTS                     

L_4C7E:
; Called/jumped from: $4B22, $4B4D
$4C7E  AD 3F 51  LDA $513F               
$4C81  CD 41 51  CMP $5141               
$4C84  B0 03     BCS L_4C89              
$4C86  4C 9B 4C  JMP L_4C9B              

L_4C89:
$4C89  F0 03     BEQ L_4C8E              
$4C8B  4C 99 4C  JMP L_4C99              

L_4C8E:
$4C8E  AD 3E 51  LDA $513E               
$4C91  CD 40 51  CMP $5140               
$4C94  B0 03     BCS L_4C99              
$4C96  4C 9B 4C  JMP L_4C9B              

L_4C99:
; Called/jumped from: $4C8B
$4C99  38        SEC                     
$4C9A  60        RTS                     

L_4C9B:
; Called/jumped from: $4C86, $4C96
$4C9B  18        CLC                     
$4C9C  60        RTS                     

L_4C9D:
; Called/jumped from: $4B2A, $4B55
$4C9D  38        SEC                     
$4C9E  AD 3E 51  LDA $513E               
$4CA1  ED 40 51  SBC $5140               
$4CA4  8D 3E 51  STA $513E               
$4CA7  AD 3F 51  LDA $513F               
$4CAA  ED 41 51  SBC $5141               
$4CAD  8D 3F 51  STA $513F               
$4CB0  60        RTS                     

L_4CB1:
; Called/jumped from: $4B42, $4D70, $4DF1
$4CB1  AE EA 3C  LDX $3CEA               
$4CB4  CA        DEX                     
$4CB5  BD 50 50  LDA $5050,X             
$4CB8  E0 01     CPX #$01                
$4CBA  F0 03     BEQ L_4CBF              
$4CBC  4C D0 4C  JMP L_4CD0              

L_4CBF:
$4CBF  48        PHA                     
$4CC0  AD E9 3C  LDA $3CE9               
$4CC3  29 03     AND #$03                
$4CC5  F0 03     BEQ L_4CCA              
$4CC7  4C CF 4C  JMP L_4CCF              

L_4CCA:
$4CCA  68        PLA                     
$4CCB  18        CLC                     
$4CCC  69 01     ADC #$01                
$4CCE  60        RTS                     

L_4CCF:
; Called/jumped from: $4CC7
$4CCF  68        PLA                     

L_4CD0:
; Called/jumped from: $4CBC
$4CD0  60        RTS                     

L_4CD1:
; Called/jumped from: $47FA
$4CD1  AD DD 50  LDA $50DD               
$4CD4  0D DE 50  ORA $50DE               
$4CD7  D0 03     BNE L_4CDC              
$4CD9  4C 27 4D  JMP L_4D27              

L_4CDC:
$4CDC  AD DE 50  LDA $50DE               
$4CDF  10 03     BPL L_4CE4              
$4CE1  4C 04 4D  JMP L_4D04              

L_4CE4:
$4CE4  AD DD 50  LDA $50DD               
$4CE7  8D 42 51  STA $5142               
$4CEA  AD DE 50  LDA $50DE               
$4CED  8D 43 51  STA $5143               

L_4CF0:
; Called/jumped from: $4D01
$4CF0  AD 42 51  LDA $5142               
$4CF3  0D 43 51  ORA $5143               
$4CF6  D0 03     BNE L_4CFB              
$4CF8  4C 27 4D  JMP L_4D27              

L_4CFB:
$4CFB  20 37 4D  JSR L_4D37              
$4CFE  20 28 4D  JSR L_4D28              
$4D01  4C F0 4C  JMP L_4CF0              

L_4D04:
; Called/jumped from: $4CE1
$4D04  20 72 44  JSR L_4472              
$4D07  AD 44 51  LDA $5144               
$4D0A  8D 42 51  STA $5142               
$4D0D  AD 45 51  LDA $5145               
$4D10  8D 43 51  STA $5143               

L_4D13:
; Called/jumped from: $4D24
$4D13  AD 42 51  LDA $5142               
$4D16  0D 43 51  ORA $5143               
$4D19  D0 03     BNE L_4D1E              
$4D1B  4C 27 4D  JMP L_4D27              

L_4D1E:
$4D1E  20 96 4D  JSR L_4D96              
$4D21  20 28 4D  JSR L_4D28              
$4D24  4C 13 4D  JMP L_4D13              

L_4D27:
; Called/jumped from: $4CD9, $4CF8, $4D1B
$4D27  60        RTS                     

L_4D28:
; Called/jumped from: $4CFE, $4D21
$4D28  AD 42 51  LDA $5142               
$4D2B  F0 03     BEQ L_4D30              
$4D2D  4C 33 4D  JMP L_4D33              

L_4D30:
$4D30  CE 43 51  DEC $5143               

L_4D33:
; Called/jumped from: $4D2D
$4D33  CE 42 51  DEC $5142               
$4D36  60        RTS                     

L_4D37:
; Called/jumped from: $4CFB
$4D37  EE ED 3C  INC $3CED               
$4D3A  AD ED 3C  LDA $3CED               
$4D3D  C9 3C     CMP #$3C                
$4D3F  B0 03     BCS L_4D44              
$4D41  4C 95 4D  JMP L_4D95              

L_4D44:
$4D44  A9 00     LDA #$00                
$4D46  8D ED 3C  STA $3CED               
$4D49  EE EC 3C  INC $3CEC               
$4D4C  AD EC 3C  LDA $3CEC               
$4D4F  C9 18     CMP #$18                
$4D51  B0 03     BCS L_4D56              
$4D53  4C 95 4D  JMP L_4D95              

L_4D56:
$4D56  A9 00     LDA #$00                
$4D58  8D EC 3C  STA $3CEC               
$4D5B  EE EB 3C  INC $3CEB               
$4D5E  EE E8 3C  INC $3CE8               
$4D61  AD E8 3C  LDA $3CE8               
$4D64  C9 07     CMP #$07                
$4D66  B0 03     BCS L_4D6B              
$4D68  4C 70 4D  JMP L_4D70              

L_4D6B:
$4D6B  A9 00     LDA #$00                
$4D6D  8D E8 3C  STA $3CE8               

L_4D70:
; Called/jumped from: $4D68
$4D70  20 B1 4C  JSR L_4CB1              
$4D73  CD EB 3C  CMP $3CEB               
$4D76  90 03     BCC L_4D7B              
$4D78  4C 95 4D  JMP L_4D95              

L_4D7B:
$4D7B  A9 01     LDA #$01                
$4D7D  8D EB 3C  STA $3CEB               
$4D80  EE EA 3C  INC $3CEA               
$4D83  AD EA 3C  LDA $3CEA               
$4D86  C9 0D     CMP #$0D                
$4D88  B0 03     BCS L_4D8D              
$4D8A  4C 95 4D  JMP L_4D95              

L_4D8D:
$4D8D  A9 01     LDA #$01                
$4D8F  8D EA 3C  STA $3CEA               
$4D92  EE E9 3C  INC $3CE9               

L_4D95:
; Called/jumped from: $4D41, $4D53, $4D78, $4D8A
$4D95  60        RTS                     

L_4D96:
; Called/jumped from: $4D1E
$4D96  AD ED 3C  LDA $3CED               
$4D99  D0 03     BNE L_4D9E              
$4D9B  4C A2 4D  JMP L_4DA2              

L_4D9E:
$4D9E  CE ED 3C  DEC $3CED               
$4DA1  60        RTS                     

L_4DA2:
; Called/jumped from: $4D9B
$4DA2  A9 3B     LDA #$3B                
$4DA4  8D ED 3C  STA $3CED               
$4DA7  AD EC 3C  LDA $3CEC               
$4DAA  D0 03     BNE L_4DAF              
$4DAC  4C B3 4D  JMP L_4DB3              

L_4DAF:
$4DAF  CE EC 3C  DEC $3CEC               
$4DB2  60        RTS                     

L_4DB3:
; Called/jumped from: $4DAC
$4DB3  A9 17     LDA #$17                
$4DB5  8D EC 3C  STA $3CEC               
$4DB8  AD E8 3C  LDA $3CE8               
$4DBB  F0 03     BEQ L_4DC0              
$4DBD  4C C8 4D  JMP L_4DC8              

L_4DC0:
$4DC0  A9 06     LDA #$06                
$4DC2  8D E8 3C  STA $3CE8               
$4DC5  4C CB 4D  JMP L_4DCB              

L_4DC8:
; Called/jumped from: $4DBD
$4DC8  CE E8 3C  DEC $3CE8               

L_4DCB:
; Called/jumped from: $4DC5
$4DCB  AD EB 3C  LDA $3CEB               
$4DCE  C9 01     CMP #$01                
$4DD0  D0 03     BNE L_4DD5              
$4DD2  4C D9 4D  JMP L_4DD9              

L_4DD5:
$4DD5  CE EB 3C  DEC $3CEB               
$4DD8  60        RTS                     

L_4DD9:
; Called/jumped from: $4DD2
$4DD9  AD EA 3C  LDA $3CEA               
$4DDC  C9 01     CMP #$01                
$4DDE  F0 03     BEQ L_4DE3              
$4DE0  4C EE 4D  JMP L_4DEE              

L_4DE3:
$4DE3  A9 0C     LDA #$0C                
$4DE5  8D EA 3C  STA $3CEA               
$4DE8  CE E9 3C  DEC $3CE9               
$4DEB  4C F1 4D  JMP L_4DF1              

L_4DEE:
; Called/jumped from: $4DE0
$4DEE  CE EA 3C  DEC $3CEA               

L_4DF1:
; Called/jumped from: $4DEB
$4DF1  20 B1 4C  JSR L_4CB1              
$4DF4  8D EB 3C  STA $3CEB               
$4DF7  60        RTS                     

STR_4DF8:
$4DF8            .text "RTC-TOOLS V1.14I",0

STR_4E09:
$4E09            .text "8. RETURN TO BASIC",0

STR_4E1C:
$4E1C            .text "PRESS A KEY <1-8> FOR SELECTION",0

STR_4E3C:
$4E3C            .text "INTERNET TIME",0

STR_4E4A:
$4E4A            .text "CURRENT UTC OFFSET: ",0

STR_4E5F:
$4E5F            .text "TIMEZONE NOT CONFIGURED",0

STR_4E77:
$4E77            .text "1. GET TIME FROM INTERNET",0

STR_4E91:
$4E91            .text "2. CHANGE UTC OFFSET",0

STR_4EA6:
$4EA6            .text "3. RETURN TO MAIN MENU",0

STR_4EBD:
$4EBD            .text "PRESS A KEY <1-3> FOR SELECTION",0

STR_4EDD:
$4EDD            .text "SET UTC OFFSET FIRST.",0

STR_4EF3:
$4EF3            .text "CONTACTING INTERNET TIME SERVER...",0

STR_4F16:
$4F16            .text "INTERNET TIME UPDATED.",0

STR_4F2D:
$4F2D            .text "INTERNET TIME UNAVAILABLE.",0

STR_4F48:
$4F48            .text "SAVING RTC CONFIG",0

STR_4F5A:
$4F5A            .text "RTC CONFIG SAVED.",0

STR_4F6C:
$4F6C            .text "RTC CONFIG SAVE FAILED.",0

STR_4F84:
$4F84            .text "DISK ERROR: ",0

STR_4F91:
$4F91            .text "SET UTC OFFSET",0

STR_4FA0:
$4FA0            .text "+/- CHANGE BY 15 MINUTES",0

STR_4FB9:
$4FB9            .text "RETURN SAVES     X CANCELS",0

STR_4FD4:
$4FD4            .text "RTC CONFIGRTC CONFIG,S,RS:RTC CONFIGRTC CONFIG,S,WRTC CONFIG.NEW,S,WS:RTC CONFIG.NEWR:RTC CONFIG=RTC CONFIG.NEWpool.ntp.org",0
$5050  1F 1C 1F 1E 1F 1E 1F 1F 1E 1F 1E 1F 08 00 00 00  .byte $1F,$1C,$1F,$1E,$1F,$1E,$1F,$1F,$1E,$1F,$1E,$1F,$08,$00,$00,$00
$5060  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5070  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5080  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5090  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50A0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50B0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50C0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50D0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50E0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$50F0  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5100  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5110  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5120  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5130  00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00  .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00
$5140  00 00 00 00 00 00 00 00 00 00 00 00              .byte $00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00,$00

L_514C:
; Called/jumped from: $4170
$514C  20 91 08  JSR PRINT_ZSTRING_XY    
$514F  A2 0D     LDX #$0D                
$5151  A0 01     LDY #$01                
$5153  20 73 08  JSR SET_CURSOR          
$5156  A2 AF     LDX #$AF                
$5158  A0 51     LDY #$51                
$515A  20 91 08  JSR PRINT_ZSTRING_XY    
$515D  A2 0E     LDX #$0E                
$515F  A0 01     LDY #$01                
$5161  20 73 08  JSR SET_CURSOR          
$5164  A2 D7     LDX #$D7                
$5166  A0 51     LDY #$51                
$5168  20 91 08  JSR PRINT_ZSTRING_XY    
$516B  A2 0F     LDX #$0F                
$516D  A0 01     LDY #$01                
$516F  20 73 08  JSR SET_CURSOR          
$5172  A2 FB     LDX #$FB                
$5174  A0 51     LDY #$51                
$5176  20 91 08  JSR PRINT_ZSTRING_XY    
$5179  A2 10     LDX #$10                
$517B  A0 01     LDY #$01                
$517D  20 73 08  JSR SET_CURSOR          
$5180  A2 22     LDX #$22                
$5182  A0 52     LDY #$52                
$5184  20 91 08  JSR PRINT_ZSTRING_XY    
$5187  A2 12     LDX #$12                
$5189  A0 01     LDY #$01                
$518B  20 73 08  JSR SET_CURSOR          
$518E  A2 40     LDX #$40                
$5190  A0 52     LDY #$52                
$5192  20 91 08  JSR PRINT_ZSTRING_XY    
$5195  A2 13     LDX #$13                
$5197  A0 01     LDY #$01                
$5199  20 73 08  JSR SET_CURSOR          
$519C  A2 64     LDX #$64                
$519E  A0 52     LDY #$52                
$51A0  20 91 08  JSR PRINT_ZSTRING_XY    
$51A3  60        RTS                     

L_51A4:
; Called/jumped from: $4202, $4216, $424F
$51A4  A9 14     LDA #$14                
$51A6  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$51A9  A9 15     LDA #$15                
$51AB  20 14 0A  JSR DELAY_OR_SCREEN_HELPER
$51AE  60        RTS                     

STR_51AF:
$51AF            .text "THE UTC VALUE DETERMINES WHAT TIME ZONE",0

STR_51D7:
$51D7            .text "YOU'RE IN. SETTING THE UTC FOR YOUR",0

STR_51FB:
$51FB            .text "LOCATION WILL ENSURE THE TIME OBTAINED",0

STR_5222:
$5222            .text "FROM THE INTERNET IS CORRECT.",0

STR_5240:
$5240            .text "EXAMPLE: MOUNTAIN STANDARD IS -7:00",0

STR_5264:
$5264            .text "         MOUNTAIN DAYLIGHT IS -6:00",0

L_5288:
; Called/jumped from: $2E9D
$5288  20 91 08  JSR PRINT_ZSTRING_XY    
$528B  A2 15     LDX #$15                
$528D  A0 06     LDY #$06                
$528F  20 73 08  JSR SET_CURSOR          
$5292  A2 20     LDX #$20                
$5294  A0 53     LDY #$53                
$5296  20 91 08  JSR PRINT_ZSTRING_XY    
$5299  60        RTS                     

L_529A:
; Called/jumped from: $2BD3
$529A  C9 58     CMP #$58                
$529C  F0 03     BEQ L_52A1              
$529E  4C AF 2B  JMP SET_DATETIME_KEY_LOOP

L_52A1:
$52A1  60        RTS                     

STR_52A2:
$52A2            .text "X=RETURN TO PREVIOUS MENU",0

L_52BC:
; Called/jumped from: $422C
$52BC  A2 15     LDX #$15                
$52BE  A0 09     LDY #$09                
$52C0  20 73 08  JSR SET_CURSOR          
$52C3  A2 16     LDX #$16                
$52C5  A0 4F     LDY #$4F                
$52C7  20 91 08  JSR PRINT_ZSTRING_XY    
$52CA  60        RTS                     

L_52CB:
; Called/jumped from: $4240
$52CB  A2 15     LDX #$15                
$52CD  A0 07     LDY #$07                
$52CF  20 73 08  JSR SET_CURSOR          
$52D2  A2 2D     LDX #$2D                
$52D4  A0 4F     LDY #$4F                
$52D6  20 91 08  JSR PRINT_ZSTRING_XY    
$52D9  60        RTS                     

STR_52DA:
$52DA            .text "USE <+> OR <-> TO CHANGE BY 15 MINUTES",0

STR_5301:
$5301            .text "<RETURN> ACCEPT     <X> CANCEL",0

STR_5320:
$5320            .text "<X> RETURN TO PREVIOUS MENU",0

STR_533C:
$533C            .text "<Y> TO SEARCH OR <N> TO CANCEL",0

STR_535B:
$535B            .text "<0> FOR MAIN MENU OR SELECT RTC NUMBER",0

UTC_PLUS_REPEAT_WRAPPER:
; Custom + hold-repeat. Captures the current physical key at $C5, performs one +15-minute adjustment, waits an initial delay, repeats while the same key remains down, and exits through release cleanup.
; Called/jumped from: $42D1
$5382  A5 C5     LDA $C5                  ; read current physical key
$5384  8D 46 54  STA $5446               
$5387  20 6C 43  JSR UTC_ADD_15_MINUTES  
$538A  20 FE 42  JSR UTC_EDITOR_REPAINT  
$538D  A2 12     LDX #$12                
$538F  A5 A2     LDA $A2                  ; jiffy clock low byte
$5391  8D 47 54  STA $5447               

L_5394:
$5394  A5 C5     LDA $C5                  ; current physical key matrix code
$5396  CD 46 54  CMP $5446               
$5399  D0 46     BNE L_53E1              

L_539B:
$539B  A5 C5     LDA $C5                  ; current physical key matrix code
$539D  CD 46 54  CMP $5446               
$53A0  D0 3F     BNE L_53E1              
$53A2  A5 A2     LDA $A2                  ; jiffy clock low byte
$53A4  CD 47 54  CMP $5447               
$53A7  F0 F2     BEQ L_539B              
$53A9  8D 47 54  STA $5447               
$53AC  CA        DEX                     
$53AD  D0 E5     BNE L_5394              

L_53AF:
; Called/jumped from: $53DE
$53AF  A5 C5     LDA $C5                  ; current physical key matrix code
$53B1  CD 46 54  CMP $5446               
$53B4  D0 2B     BNE L_53E1              
$53B6  20 6C 43  JSR UTC_ADD_15_MINUTES  
$53B9  20 FE 42  JSR UTC_EDITOR_REPAINT  
$53BC  A2 05     LDX #$05                
$53BE  A5 A2     LDA $A2                  ; jiffy clock low byte
$53C0  8D 47 54  STA $5447               

L_53C3:
$53C3  A5 C5     LDA $C5                  ; current physical key matrix code
$53C5  CD 46 54  CMP $5446               
$53C8  D0 17     BNE L_53E1              

L_53CA:
$53CA  A5 C5     LDA $C5                  ; current physical key matrix code
$53CC  CD 46 54  CMP $5446               
$53CF  D0 10     BNE L_53E1              
$53D1  A5 A2     LDA $A2                  ; jiffy clock low byte
$53D3  CD 47 54  CMP $5447               
$53D6  F0 F2     BEQ L_53CA              
$53D8  8D 47 54  STA $5447               
$53DB  CA        DEX                     
$53DC  D0 E5     BNE L_53C3              
$53DE  4C AF 53  JMP L_53AF              

L_53E1:
$53E1  4C 48 54  JMP UTC_REPEAT_RELEASE_CLEANUP

UTC_MINUS_REPEAT_WRAPPER:
; Custom - hold-repeat. Mirrors the + wrapper for -15-minute adjustment.
; Called/jumped from: $42D8
$53E4  A5 C5     LDA $C5                  ; read current physical key
$53E6  8D 46 54  STA $5446               
$53E9  20 B4 43  JSR UTC_SUB_15_MINUTES  
$53EC  20 FE 42  JSR UTC_EDITOR_REPAINT  
$53EF  A2 12     LDX #$12                
$53F1  A5 A2     LDA $A2                  ; jiffy clock low byte
$53F3  8D 47 54  STA $5447               

L_53F6:
$53F6  A5 C5     LDA $C5                  ; current physical key matrix code
$53F8  CD 46 54  CMP $5446               
$53FB  D0 46     BNE L_5443              

L_53FD:
$53FD  A5 C5     LDA $C5                  ; current physical key matrix code
$53FF  CD 46 54  CMP $5446               
$5402  D0 3F     BNE L_5443              
$5404  A5 A2     LDA $A2                  ; jiffy clock low byte
$5406  CD 47 54  CMP $5447               
$5409  F0 F2     BEQ L_53FD              
$540B  8D 47 54  STA $5447               
$540E  CA        DEX                     
$540F  D0 E5     BNE L_53F6              

L_5411:
; Called/jumped from: $5440
$5411  A5 C5     LDA $C5                  ; current physical key matrix code
$5413  CD 46 54  CMP $5446               
$5416  D0 2B     BNE L_5443              
$5418  20 B4 43  JSR UTC_SUB_15_MINUTES  
$541B  20 FE 42  JSR UTC_EDITOR_REPAINT  
$541E  A2 05     LDX #$05                
$5420  A5 A2     LDA $A2                  ; jiffy clock low byte
$5422  8D 47 54  STA $5447               

L_5425:
$5425  A5 C5     LDA $C5                  ; current physical key matrix code
$5427  CD 46 54  CMP $5446               
$542A  D0 17     BNE L_5443              

L_542C:
$542C  A5 C5     LDA $C5                  ; current physical key matrix code
$542E  CD 46 54  CMP $5446               
$5431  D0 10     BNE L_5443              
$5433  A5 A2     LDA $A2                  ; jiffy clock low byte
$5435  CD 47 54  CMP $5447               
$5438  F0 F2     BEQ L_542C              
$543A  8D 47 54  STA $5447               
$543D  CA        DEX                     
$543E  D0 E5     BNE L_5425              
$5440  4C 11 54  JMP L_5411              

L_5443:
$5443  4C 48 54  JMP UTC_REPEAT_RELEASE_CLEANUP
$5446  00 00                                            .byte $00,$00

UTC_REPEAT_RELEASE_CLEANUP:
; Clears the keyboard-buffer count at $C6 after physical-key release, preventing a queued + or - from retriggering the repeat sequence, then returns to the original UTC GETIN loop.
; Called/jumped from: $53E1, $5443
$5448  A9 00     LDA #$00                
$544A  85 C6     STA $C6                  ; keyboard buffer count
$544C  4C C5 42  JMP UTC_EDITOR_KEY_LOOP 

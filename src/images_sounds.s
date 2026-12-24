; ***********************************************************************************
; Welcome to the Motorola 68K Assembler source code for 'Tempest 2000' by Jeff Minter.
;
;                                                                                                                 
;                                       =====                                                                     
;                                    ===========                                                                  
;                                 ====== ==  ======                                                               
;                              ======    ==     ======                                                            
;                           ======       ==        ======                                                         
;                        =========       ==       ==========                                                      
;                     ======    ====     ==      ===    =======                                                   
;                  ======         ===    ===   ====         ======                                                
;               ===========        ==============         ===========                                             
;            ======  ============  ======   ======  ===========  ======                                           
;          =====           ===========         ===========          ======                                        
;       ===========================               ===========================                                     
;       =========================                   =========================                                     
;        ===              ========                 ========              ===                                      
;         ====    ============= ====             ==== =============    ===                                        
;           =============     =========================     =============                                         
;            ====         ======= ================  ======          ===                                           
;              ===      ======   ===   ==   ==   ===   ======      ===                                            
;               ==== ======    ====   ==    ===   ====    ====== ====                                             
;                 ======      ===     ==     ==    ====      ======                                               
;                  ====     ====     ==      ===     ===      ====                                                
;                    ===   ===       ==       ==      ====   ===                                                  
;                     =======       ==        ===       =======                                                   
;                       =====================================                                                     
;                         =================================                                                       
;                                                                                                                 
;                                                                                                                 
; Fig 1. Ascii rendering of the 'pentagon' web used in level 27 of Tempest 2000.
;
; This source code was originally 'leaked' by 'JaySmith2000' in August 2008,
; who sold it on CD as part of a release entitled the 'Jaguar Sector II Source Code
; Collection':
;  https://web.archive.org/web/20131117222232/http://www.jaysmith2000.com/Jagpriceguide.htm
;
; This is a cleaned-up and commented version of the source code file 'images_sounds.s'.
;
; All hardcoded ROM addresses have been replaced with symbolized references while
; preserving the original padding so the build remains byte-for-byte identical to
; the original 1994 release.
;
; All original variable and routine names are preserved.
;
; The home of this file and the rest of the Tempest 2000 source code is:
;    https://github.com/mwenge/tempest2k 
;
; images_sounds.s contains image and sound data.
; ***********************************************************************************

        .globl  pic
        .globl  pic2
        .globl  pic3
        .globl  pic3_atari
        .globl  pic4
        .globl  pic5
        .globl  pic6
        .globl  digits
        .globl  modbase
        .globl  tune1
        .globl  samtab

; beasty3-trunc.cry omits the first $90 bytes of beasty3.cry (which overlapped
; the tail of yakgpu in the original ROM layout), so pic sits $90 bytes before it.
pic_trunc:
pic     EQU pic_trunc-$90
        .incbin "images/beasty3-trunc.cry"
pic2:
        .incbin "images/beasty4.cry"
digits  EQU pic2+92800         ; start address of zero digit
pic3:
        .incbin "images/beasty5.cry"
pic3_atari EQU pic3+(640*11)   ; Atari logo offset in pic3
pic4:
        .incbin "images/beasty6.cry"
pic5:
        .incbin "images/beasty7.cry"
pic6:
        .incbin "images/beasty8.cry"

modbase:
modtable:
        .dc.l tune13_mod       ; tune13.mod
        .dc.l tune7_mod        ; tune7.mod
        .dc.l tune1_mod        ; tune1.mod
        .dc.l tune3_mod        ; tune3.mod
        .dc.l rave4_mod        ; rave4.mod
        .dc.l tune5_mod        ; tune5.mod
        .dc.l tune12_mod       ; tune12.mod
        .dc.l 0

; This is a fragment of data from beasty8.cry.
; It must have ended up here and not been overwritten somehow.
; This is what it looks like in beasty8.cry, starting at position
; 0xf466 in that file:
; 0000f460: 0000 0000 0000 e37b 0000 e37b fbab fb97  .......{...{....
; 0000f470: f05f f053 f053 f053 f047 f047 f047 f03f  ._.S.S.S.G.G.G.?
; 0000f480: f03f f03f f033 f033 f033 f027 f027 f027  .?.?.3.3.3.'.'.'
; 0000f490: f01f f01f f01f f013 f013 f013 f00b fcbb  ................
; 0000f4a0: ebcb 0000 0000 0000 0000 0000 e37b 0000  .............{..
; 0000f4b0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
; 0000f4c0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
; 0000f4d0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
; 0000f4e0: 0000 0000 0000 0000 0000 0000 0000 0000  ................
; 0000f4f0: 0000 0000 0000 0000 0000 0000 0000 0000  ................

        .dc.l $e37b0000, $e37b0f1b, $f953fa63, $fa63fd5b
        .dc.l $fd4ff943, $f053f047, $f03ff03f, $f03ff033
        .dc.l $f033f033, $f027f027, $f027f01f, $f01ff943
        .dc.l $fd4ffc57, $fc57fd5b, $fc3f0f1b, $00000000
        .dc.l $00000000, $0000e37b, $0000e37b, $fbabfb97
        .dc.l $f05ff053, $f053f053, $f047f047, $f047f03f
        .dc.l $f03ff03f, $f033f033, $f033f027, $f027f027
        .dc.l $f01ff01f, $f01ff013, $f013f013, $f00bfcbb
        .dc.l $ebcb0000, $00000000, $00000000, $e37b0000
        .dc.l $00000000, $00000000, $00000000, $00000000
        .dc.l $00000000, $00000000, $00000000, $00000000
        .dc.l $00000000, $00000000, $00000000, $00000000
        .dc.l $00000000, $00000000, $00000000, $00000000
        .dc.l $00000000, $00000000, $00000000, $00000000

; MOD music files start here.
tune13_mod:
        .incbin "sounds/tune13.mod"
        .dc.l 0
tune7_mod:
        .incbin "sounds/tune7.mod"
        .dc.l 0
tune1:
tune1_mod:
        .incbin "sounds/tune1.mod"
        .dc.l 0
tune3_mod:
        .incbin "sounds/tune3.mod"
        .dc.l 0
rave4_mod:
        .incbin "sounds/rave4.mod"
        .dc.l 0
tune5_mod:
        .incbin "sounds/tune5.mod"
        .dc.l 0
tune12_mod:
        .incbin "sounds/tune12.mod"
        .dc.l 0

; This contains fragments of tune12.mod, tune7.mod, and tune6.mod.
; The data is the 'sample' data from each mod file since that tends to take
; up most of each file and appear towards the end. It tells us that at one
; time tune6.mod was included in the build.
; Bytes 0     - 3192   tune12.mod
; Bytes 3192  - 23176  tune7.mod
; Bytes 23176 - end    tune6.mod
        .incbin "incbin/paddingbetweentunesandsmp.bin"

; ***********************************************************************************
; Sound effects sample metadata table (40 bytes per entry)
;   20 bytes: name
;   dc.w:     priority, period
;   dc.l:     start, length (<< 8), repeat start, repeat length (<< 8)
; ***********************************************************************************
samtab:
        ; 0: Engine Noise 1
        .dc.b "Engine Noise 1      "
        .dc.w $0001, $01ac
        .dc.l sample_01, $0011a000, sample_01+$2, $00119e00

        ; 1: Player Shot Normal 2
        .dc.b "Player Shot Normal 2"
        .dc.w $0002, $01ac
        .dc.l sample_02, $0008e800, sample_02, $00000000

        ; 2: Engine Noise
        .dc.b "Engine Noise        "
        .dc.w $0003, $01ac
        .dc.l sample_03, $00337800, sample_03+$c0e, $00259400

        ; 3: Player Death (unused/null)
        .dc.b "Player Death        "
        .dc.w $0004, $00d6
        .dc.l 0, $00549a00, 0, $00000000

        ; 4: Player Death 2 (unused/null)
        .dc.b "Player Death 2      "
        .dc.w $0005, $01ac
        .dc.l 0, $00245800, 0, $00000000

        ; 5: Player Shot Normal
        .dc.b "Player Shot Normal  "
        .dc.w $0006, $01ac
        .dc.l sample_06, $0007a400, sample_06, $00000000

        ; 6: Player Jump
        .dc.b "Player Jump         "
        .dc.w $0007, $01ac
        .dc.l sample_07, $0018de00, sample_07, $00000000

        ; 7: Crackle
        .dc.b "Crackle             "
        .dc.w $0008, $00d6
        .dc.l sample_08, $00459400, sample_08, $00000000

        ; 8: Cleared Level
        .dc.b "Cleared Level       "
        .dc.w $0009, $01ac
        .dc.l sample_09, $0037a200, sample_09, $00000000

        ; 9: Warp
        .dc.b "Warp                "
        .dc.w $000a, $0238
        .dc.l sample_10, $006ec800, sample_10, $00000000

        ; 10: Large Explosion
        .dc.b "Large Explosion     "
        .dc.w $000b, $01ac
        .dc.l sample_11, $0050c200, sample_11, $00000000

        ; 11: Powered Up Shot
        .dc.b "Powered Up Shot     "
        .dc.w $000c, $01ac
        .dc.l sample_12, $00197600, sample_12, $00000000

        ; 12: Get Power Up
        .dc.b "Get Power Up        "
        .dc.w $000d, $01ac
        .dc.l sample_13, $001aea00, sample_13, $00000000

        ; 13: Tink For Spike
        .dc.b "Tink For Spike      "
        .dc.w $000e, $00fe
        .dc.l sample_14, $00040e00, sample_14, $00000000

        ; 14: NME At Top Of Web
        .dc.b "NME At Top Of Web   "
        .dc.w $000f, $01ac
        .dc.l sample_15, $00001e00, sample_15, $00000000

        ; 15: Pulse For Pulsar
        .dc.b "Pulse For Pulsar    "
        .dc.w $0010, $0358
        .dc.l sample_16, $0019fe00, sample_16, $00000000

        ; 16: Normal Explosion
        .dc.b "Normal Explosion    "
        .dc.w $0011, $00d6
        .dc.l sample_17, $002ab600, sample_17, $00000000

        ; 17: Extra Explosion
        .dc.b "Extra Explosion     "
        .dc.w $0012, $0358
        .dc.l sample_18, $0018ca00, sample_18, $00000000

        ; 18: Static or Pulsar
        .dc.b "Static or Pulsar    "
        .dc.w $0013, $011c
        .dc.l sample_19, $003fe400, sample_19, $00000000

        ; 19: Pulsar Pulse
        .dc.b "Pulsar Pulse        "
        .dc.w $0014, $0358
        .dc.l sample_20, $000f0c00, sample_20, $00000000

        ; 20: Off Shielded NME
        .dc.b "Off Shielded NME    "
        .dc.w $0015, $00aa
        .dc.l sample_21, $0027ca00, sample_21, $00000000

        ; 21: Excellent
        .dc.b "Excellent           "
        .dc.w $0016, $0200
        .dc.l sample_22, $00597600, sample_22, $00000000

        ; 22: Superzapper Recharge
        .dc.b "Superzapper Recharge"
        .dc.w $0016, $0200
        .dc.l sample_23, $00a95800, sample_23, $00000000

        ; 23: yes
        .dc.b "yes                 "
        .dc.w $0018, $0200
        .dc.l sample_24, $005a6c00, sample_24+$2, $005a6a00

        ; 24: oneup
        .dc.b "oneup               "
        .dc.w $0019, $0200
        .dc.l sample_25, $0043ae00, sample_25, $00000000

        ; 25: screeeam
        .dc.b "screeeam            "
        .dc.w $001a, $0200
        .dc.l sample_26, $00456800, sample_26, $00000000

        ; 26: sexy yes 1
        .dc.b "sexy yes 1          "
        .dc.w $001b, $0200
        .dc.l sample_27, $002c5400, sample_27, $00000000

        ; 27: sexy yes 2
        .dc.b "sexy yes 2          "
        .dc.w $001c, $0200
        .dc.l sample_28, $00323600, sample_28, $00000000

        ; 28: tink
        .dc.b "tink                "
        .dc.w $001e, $0200
        .dc.l sample_29, $0005ce00, sample_29, $00000000

        ; 29: zero
        .dc.b "zero                "
        .dc.w $001f, $0200
        .dc.l sample_30, $00000800, sample_30, $00000000

        ; 30: dummy
        .dc.b "dummy               "
        .dc.w $0020, $0200
        .dc.l sample_dummy, $00a1d800, sample_dummy, $00000000

        ; Trailing 40 bytes of padding from original sound_samples_table.bin
        .dc.l $0202fe0d, $04040b00, $fb000cff, $ff0708f9, $0105f2fe
        .dc.l $0f170d13, $0b0205fb, $f1e7fb0a, $0e1e1306, $fbf0efee

; ***********************************************************************************
; Sound effect PCM sample data
; ***********************************************************************************
sample_01:
        .incbin "sounds/samples/01"
        .dc.l 0
sample_02:
        .incbin "sounds/samples/02"
        .dc.l 0
sample_03:
        .incbin "sounds/samples/03"
        .dc.l 0
sample_06:
        .incbin "sounds/samples/06"
        .dc.l 0
sample_07:
        .incbin "sounds/samples/07"
        .dc.l 0
sample_08:
        .incbin "sounds/samples/08"
        .dc.l 0
sample_09:
        .incbin "sounds/samples/09"
        .dc.l 0
sample_10:
        .incbin "sounds/samples/10"
        .dc.l 0
sample_11:
        .incbin "sounds/samples/11"
        .dc.l 0
sample_12:
        .incbin "sounds/samples/12"
        .dc.l 0
sample_13:
        .incbin "sounds/samples/13"
        .dc.l 0
sample_14:
        .incbin "sounds/samples/14"
        .dc.l 0
sample_15:
        .incbin "sounds/samples/15"
        .dc.l 0
sample_16:
        .incbin "sounds/samples/16"
        .dc.l 0
sample_17:
        .incbin "sounds/samples/17"
        .dc.l 0
sample_18:
        .incbin "sounds/samples/18"
        .dc.l 0
sample_19:
        .incbin "sounds/samples/19"
        .dc.l 0
sample_20:
        .incbin "sounds/samples/20"
        .dc.l 0
sample_21:
        .incbin "sounds/samples/21"
        .dc.l 0
sample_22:
        .incbin "sounds/samples/22"
        .dc.l 0
sample_23:
        .incbin "sounds/samples/23"
        .dc.l 0
sample_24:
        .incbin "sounds/samples/24"
        .dc.l 0
sample_25:
        .incbin "sounds/samples/25"
        .dc.l 0
sample_26:
        .incbin "sounds/samples/26"
        .dc.l 0
sample_27:
        .incbin "sounds/samples/27"
        .dc.l 0
sample_28:
        .incbin "sounds/samples/28"
        .dc.l 0
sample_29:
        .incbin "sounds/samples/29"
        .dc.l 0
sample_30:
        .incbin "sounds/samples/30"
        .dc.l 0
sample_dummy:
        .incbin "sounds/samples/15"

; This contains fragments of sample data.
; sample 28 (trimmed to $2788 bytes to keep the cartridge ROM at exactly 2 MB)
        .incbin "incbin/paddingaftersamples.bin", $2788

; vim:ft=asm68k ts=2

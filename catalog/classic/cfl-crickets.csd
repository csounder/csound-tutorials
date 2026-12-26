<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-crickets.csd: Crickets
; Hans Mikelson, Colman O'Reilly. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;  Crickets
; ; by Hans Mikelson 1999
; ; Adapted for CsoundForLive by Colman O'Reilly
; ; www.csoundforlive.com

gkloop    init      0.5                                 ; Loop time, 0.1 to 4
gkrand    init      0                                   ; Random
          seed      0

          turnon    10
          turnon    22
          instr     1999                                ; the end
          event_i   "e", 0, 8
          endin

          instr     10
ktrig     metro     100
          endin

          instr     1
; ; Added randomness to amplitude
ktrig     metro     gkrand
          if ktrig == 1 then
kramp     rand      1
; kramp = kramp + .5
          endif

          if gkrand == 0 then
kramp     =         1
          endif

iamp      =         1*p5/127                            ; AMPLITUDE

ifqc      =         cpsmidinn(p4)

ifqc      =         ifqc*.001                           ; FREQUENCY MODIFICATION

ipuls     =         2                                   ; PULSE TABLE

iftab     =         3                                   ; FREQUENCY TABLE

iltab     =         4                                   ; LOOP TABLE

ilpetab   =         8                                   ; LOOP ENVELOPE TABLE

ifetab    =         6                                   ; FREQUENCY ENVELOPE TABLE

ibasef    =         19                                  ; BASE PULSE FREQUENCY

iv        =         iamp/10000                          ; HIGH SHELF LEVEL

kaf       oscili    2, 1/gkloop, iltab                  ; PULSE ENVELOPE FM
kamp1     oscili    1, 1/gkloop, ilpetab                ; LOOP ENVELOPE

kfenv     oscili    1, 1/gkloop, ifetab                 ; LOOP FREQUENCY ENVELOPE

kamp2     oscili    1, ibasef*kaf, ipuls                ; GENERATE PULSE STREAM

kamp      =         sqrt(kamp1*kamp2)                   ; MAKE IT ROUNDED

kfqc1     oscil     4800*kfenv*ifqc, ibasef*kaf, iftab  ; FUNDAMENTAL FQC

kfqc2     oscil     9500*kfenv*ifqc, ibasef*kaf, iftab  ; OVERTONE

kdclck    linsegr   0, .005, 1, 0.1, .001               ; DECLICK ENVELOPE

afnd      oscil     kamp, kfqc1, 1                      ; FUNDAMENTAL OSCILLATOR

ahrm      oscil     kamp, kfqc2, 1                      ; OVERTONE OSCILLATOR

aout      pareq     (afnd+ahrm*.04)*iamp*kdclck, 7000, iv, .707, 2 ; SET HIGH SHELF FILTER LOW FOR DISTANT CRICKETS

          outs      aout*kramp, aout*kramp
; OUTPUT THE SOUND WITH PANNING

          endin

; ; Voice "Stealing" Instrument
          instr     22
kinstr    init      1
kactive   active    kinstr
          if kactive > 24 then
          turnoff2  kinstr, 1, 0.1
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
; SCO

f 1 0 65536 10 1

f 2 0 1024 7 0 306 1 306 0 412 0

f 3 0 1024 7 1 153 .97 153 .92 306 .85 412 1

f 4 0 1024 7 1 43 1 10 .5 961 .5 10 1

f 5 0 1024 7 .5 43 .5 10 .8 240 1 10 0 721 0 10 .5  ; LOOP ENVELOPE

f 8 0 1024 7 .5 43 .5 10 .8 300 1 10 0 661 0 10 .5  ; LOOP ENVELOPE

f 6 0 1024 7 .9 43 .9 10 1 961 1 10 .9

f 7 0 1024 7 1 1024 1

; CRICKET

;     Sta  Dur   Amp    Fqc  PlsTab  FqcTab  Loop  LoopFM   LoopEnv  FqcEnv Pan

; i14  0 30   3200   .858

; I14 0.75 30     5300   1.05 2       3       .6    4        8        6     .8
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>

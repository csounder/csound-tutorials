<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-fdn-gardner.csd: Gardner's Large Room
; Hans Mikelson. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Csound system for implementing reverbs based on nested all-pass filters
; similar to those used by William Gardner (MIT)
; Coded by Hans Mikelson 12/2/97-3/8/98

; 27. Large  Room Reverb with input control
          zakinit   30, 30

          instr     3
iamp      =         p4
ioutch    =         p5
ain       diskin2   "fox.wav", 1, 0, 1                     ; the live input
          zaw       ain, ioutch
          outall    (ain*iamp)*.54
          endin

; Large Room Reverb
          instr     27

idur      =         p3
iamp      =         p4
iinch     =         p5
idecay    =         p6
idense    =         p7
idense2   =         p8
ipreflt   =         p9
ihpfqc    =         p10
ilpfqc    =         p11
ioutch    =         p12

aout91    init      0
adel01    init      0
adel11    init      0
adel51    init      0
adel52    init      0
adel91    init      0
adel92    init      0
adel93    init      0

kdclick   linseg    0, .002, iamp, idur-.004, iamp, .002, 0

; Initialize
asig0     zar       iinch
aflt01    butterlp  asig0, ipreflt                         ; Pre-Filter
aflt02    butterhp  .5*aout91, ihpfqc                      ; Feed-Back Filter
aflt03    butterlp  aflt02, ilpfqc                         ; Feed-Back Filter
asum01    =         aflt01+.5*idense2*aflt03               ; Initial Mix

; All-Pass 1
asub01    =         adel01-.3*idense*asum01                ; Feedforward
adel01    delay     asum01+.3*idense*asub01, .008*idecay   ; Feedback

; All-Pass 2
asub11    =         adel11-.3*idense*asub01                ; Feedforward
adel11    delay     asub01+.3*idense*asub11, .012*idecay   ; Feedback

adel21    delay     asub11, .004*idecay                    ; Delay 1
adel41    delay     adel21, .017*idecay                    ; Delay 2

; Single Nested All-Pass
asum51    =         adel52-.25*adel51*idense               ; Inner Feedforward
aout51    =         asum51-.50*adel41*idense               ; Outer Feedforward
adel51    delay     adel41+.50*aout51*idense, .025*idecay  ; Outer Feedback
adel52    delay     adel51+.25*asum51*idense, .062*idecay  ; Inner Feedback

adel61    delay     aout51, .031*idecay                    ; Delay 3
adel81    delay     adel61, .003*idecay                    ; Delay 4

; Double Nested All-Pass
asum91    =         adel92-.25*adel91*idense               ; First Inner Feedforward
asum92    =         adel93-.25*asum91*idense               ; Second Inner Feedforward
aout91    =         asum92-.50*adel81*idense               ; Outer Feedforward
adel91    delay     adel81+.50*aout91*idense, .120*idecay  ; Outer Feedback
adel92    delay     adel91+.25*asum91*idense, .076*idecay  ; First Inner Feedback
adel93    delay     asum91+.25*asum92*idense, .030*idecay  ; Second Inner Feedback

aout      =         .8*aout91+.8*adel61+1.5*adel21         ; Combine outputs

          zaw       aout*kdclick, ioutch

          endin

; Output For reverb
          instr     90

idur      =         p3
igain     =         p4
iinch     =         p5

kdclik    linseg    0, .002, igain, idur-.004, igain, .002, 0

ain       zar       iinch
          outs      (ain*kdclik)*.54, (-ain*kdclik)*.54    ; Inverting one side makes the sound
          endin                                            ; seem to come from all around you.

; This may cause some problems with certain
; surround sound systems

; Output For reverb
          instr     91

idur      =         p3
igain     =         p4
iinch1    =         p5
iinch2    =         p6

kdclik    linseg    0, .002, igain, idur-.004, igain, .002, 0

ain1      zar       iinch1
ain2      zar       iinch2
          outs      (ain1*kdclik)*.54, (ain2*kdclik)*.54

          endin

          instr     99
          zacl      0, 30
          endin
</CsInstruments>
<CsScore>
; Reverbs derived from those presented by Bill Gardner
; using nested all-pass filters.
; Coded by Hans Mikelson 1998

; 27. Large Room Reverb with controls

f 1 0 65536 10 1
f 2 0 65536 10 1 .1 .2 .4 .1 .5

; Large Room Reverb
;   Sta Dur Amp OutCh
i 3 0.0 22  .5  1
;    Sta Dur Amp InCh Decay Densty1 Densty2 PreFilt HiPass LoPass OutCh
i 27 0.0 22  .5  1    1.50  .80     1.4     10000   5100   200    6
i 27 0.0 22  .5  1    1.52  .82     1.5     10100   5000   210    7

i 90 0 22 1 1
; Reverb Mixer
;    Sta Dur Amp InCh1 InCh2
i 91 0   22  1   6     7
; Clear Zak
;     Sta  Dur
i 99 22 1
</CsScore>
</CsoundSynthesizer>

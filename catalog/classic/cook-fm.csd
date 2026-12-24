<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-fm.csd: A Delay Line That Plays FM
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1          ; Audio FM Of Sample.

p3        =         p3 + .1    ; Adjust length to compensate for delay
ilevl     =         p4         ; Output level
idepth    =         p5/1000    ; Convert depth to ms
ifreq1    =         p6         ; Start mod freq
ifreq2    =         p7         ; End mod freq
iwave     =         p8         ; Modulation waveform
ifm       =         p9/100000  ; Self-modulation

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

ksweep    expseg    ifreq1, p3, ifreq2
afm1      oscili    idepth, ksweep, iwave
afm2      =         ain*ifm
ax        delayr    .1
aout      deltapi   .05 + afm1 + afm2
          delayw    ain
          outall    (aout*ilevl)/32768

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; Sine
f 2 0 8193 7 0 2048 1 4096 -1 2048 0  ; Tri
f 3 0 8193 7 1 4096 1 0 -1 4096 -1  ; Square
f 4 0 8193 7 -1 8192 1  ; Ramp

; Max depth = 50ms

;   Strt Leng Levl Depth Freq1 Freq2 Wave Self-mod
i 1 0.00 1.00 1.00 10.0  1.00  5000  01   0.00
i 1 2.00 .    .    0.00  10.0  10.0  01   1.00
i 1 4.00 .    .    25.0  0.10  9999  04   0.00
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-tr-808-hi-hat.csd: TR-808 Hi-Hat
; Steven Cook. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                  ; Roland TR808 Cymbal ?

p3        =         (p5 = 0 ? 1 : .15)                 ; Select open or closed
ifreq     =         p4*540                             ; Tune

aenv      expsega   .1, .0005, 30000, p3 - .0005, .01  ; Percussive envelope
asqr1     oscil     1, ifreq, 1, -1                    ; Oscillator 1
asqr2     oscil     1, ifreq*1.4471, 1, -1             ; Oscillator 2
asqr3     oscil     1, ifreq*1.6170, 1, -1             ; Oscillator 3
asqr4     oscil     1, ifreq*1.9265, 1, -1             ; Oscillator 4
asqr5     oscil     1, ifreq*2.5028, 1, -1             ; Oscillator 5
asqr6     oscil     1, ifreq*2.6637, 1, -1             ; Oscillator 6
a808      sum       asqr1, asqr2, asqr3, asqr4, asqr5, asqr6 ; Sum
a808      butterhp  a808, 5270                         ; Highpass filter
a808      butterhp  a808, 5270                         ; Highpass filter
          outall    (a808*aenv)/48188                  ; Output

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 7 1 2048 1 0 0 2048 0  ; Square wave
t 0 240
i 1 0.0  1 1   1
i 1 0.5  1 1   1
i 1 1.0  1 1   1
i 1 1.5  1 1   0
i 1 2.0  1 1   1
i 1 2.5  1 1   1
i 1 3.0  1 1   1
i 1 3.5  1 1   0
i 1 4.0  1 1   1
i 1 4.5  1 1   1
i 1 5.0  1 1   1
i 1 5.5  1 1   0
i 1 6.0  1 1   1
i 1 6.5  1 1   1
i 1 7.0  1 1   1
i 1 7.5  1 1   0
i 1 8.0  1 1.2 1
i 1 8.5  1 1.2 1
i 1 9.0  1 1.2 1
i 1 9.5  1 1.2 0
i 1 10.0 1 1.2 1
i 1 10.5 1 1.2 1
i 1 11.0 1 1.2 1
i 1 11.5 1 1.2 0
i 1 12.0 1 1.2 1
i 1 12.5 1 1.2 1
i 1 13.0 1 1.2 1
i 1 13.5 1 1.2 0
i 1 14.0 1 1.2 1
i 1 14.5 1 1.2 1
i 1 15.0 1 1.2 1
i 1 15.5 1 1.2 0
e
</CsScore>
</CsoundSynthesizer>

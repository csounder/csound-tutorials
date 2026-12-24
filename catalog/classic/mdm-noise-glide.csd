<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-noise-glide.csd: Risset's Falling Noise
; Jacob Joaquin. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

icps      =         cpsmidinn(p4)
iamp      =         .244
iamp2     =         .061
ipch      =         icps                         ; STARTING PITCH
ipch2     =         icps * .0625                 ; ENDING PITCH
kres      init      0.01                         ; controller 1, .01 to .2
ifn       =         4                            ; UNIFORM WHITE NOISE
kenv2     expon     ipch, 8, ipch2               ; PITCH ENVELOPE
kenv3     line      iamp, 8, iamp2               ; AMPLITUDE ENVELOPE
aosc      oscil     kenv3, 440, ifn              ; GENERATES SOUND
abp       butterbp  aosc, kenv2, kenv2 * kres    ; BANDPASS FILTER
abp       butterbp  abp, kenv2, kenv2 * kres     ; BANDPASS FILTER
aosc      balance   abp, aosc                    ; BALANCE FILTERED SOUND W/ ORIGINAL
kenv      linseg    0, 8 * .125, 1, 8 * .875, 0  ; POST AMPLITUDE ENVELOPE
aosc      =         aosc * kenv                  ; APPLIES AMPLITUDE ENVELOPE TO SIGNAL
kmgate    linsegr   0, .01, 1, 2, 0
          outs      aosc * kmgate, aosc * kmgate ; OUTS THE SIGNALS

          endin
</CsInstruments>
<CsScore>
f 1 0 8192 10 1
f 2 0 8192 7 -1 8192 1
f 3 0 8192 7 1 4096 1 0 -1 4096 -1
f 4 0 8192 21 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>

<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-metal-table.csd: A Waveform that Trembles
; Rory Walsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; no need to build this entire table, "gifTriMet ftgen 7, 0, 65, 2, 0" would ahve done,
; but I wanted to test it against the table I fill in my UDO
gifTriMet ftgen     7, 0, 65, 2, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 15, 14, 13, 12, 11, 10, 9, \
                      8, 7, 6, 5, 4, 3, 2, 1, 0, -1, -2, -3, -4, -5, -6, -7, -8, -9, -10, -11, -12, -13, -14, -15, \
                      -16, -15, -14, -13, -12, -11, -10, -9, -8, -7, -6, -5, -4, -3, -2, -1

; replicates your ftgenonce call..
          opcode    JitterTable, 0, kkk
kTriJittAmp, kTriJittMin, kTriJittMax xin
kCount    =         0
          while kCount<16 do     ; scaling by 1/20 to ensure it doesn't go above below 1/-1, and leave roomfor added jitter...
kJitValue jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          tabw      kJitValue+kCount*(1/20), kCount, gifTriMet
          kCount+=1
          od
          while kCount<33 do
kJitValue jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          tabw      kJitValue+(32-kCount)*(1/20), kCount, gifTriMet
          kCount+=1
          od
          while kCount<48 do
kJitValue jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          tabw      kJitValue+(32-kCount)*(1/20), kCount, gifTriMet
          kCount+=1
          od
          while kCount<64 do
kJitValue jitter    kTriJittAmp, kTriJittMin, kTriJittMax
          tabw      kJitValue+(kCount-64)*(1/20), kCount, gifTriMet
          kCount+=1
          od
          endop

; trigger by the keyboard
          instr     1
iamp      =         p4
icps      =         p5

kTriJittAmp init      .0001      ; Jitter amplitude slider, 0.001 to 0.05
kTriPreMirrAmp init      1.0000  ; Pre mirror amplitude slider, 1 to 13.5
kTriJittMin init      0.01
kTriJittMax init      19.9

          JitterTable kTriJittAmp, kTriJittMin, kTriJittMax

aosc      oscili    kTriPreMirrAmp, icps, 7
amirr     mirror    aosc, -1, 1
amix      =         amirr * iamp
          outs      amix*.0035, amix*.0035

          endin
</CsInstruments>
<CsScore>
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

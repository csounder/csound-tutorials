<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-freq-invert.csd: The Spectrum Upside Down
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_freqinverter, a, akkkkki
ain, kmin, kmax, kcenter, kcut, kbypass, ifftsize xin

ioverlap  =         ifftsize/64
iwinsize  =         ifftsize
iwintype  =         1
ifftres   =         sr / ifftsize
ifftbins  =         (ifftsize / 2) + 1
ifnf      ftgen     0, 0, ifftsize, 7, 0       ; table allocated for input frequencies
ifng      ftgen     0, 0, ifftsize, 7, 0       ; Table allocated for output frequencies
ifna      ftgen     0, 0, ifftsize, 7, 0       ; Table allocted for input amplitudes
ifnb      ftgen     0, 0, ifftsize, 7, 0       ; Table allocated for output amplitudes

; Delay the original signal to get smooth bypass crossing
abuf      delayr    0.1
adel      deltapn   ifftsize
          delayw    ain

          if kbypass == 0 then
          kgoto Process
          else
aout      =         adel
          kgoto Output
          endif

Process:
; Set the basic parameters of the opcode
klowbw    =         kcenter - kmin
khighbw   =         kmax - kcenter
kfactor   =         khighbw / klowbw
; FFT analyse the input and write it into a table
fsig      pvsanal   ain, ifftsize, ioverlap, iwinsize, iwintype
fsrc      pvslock   fsig, 1
kflag     pvsftw    fsrc, ifna, ifnf

          if kflag == 1 then
; We have analysis data, that we can process
kndx      =         0
loop:
kfreq     tab       kndx, ifnf
kamp      tab       kndx, ifna
; Calculate the new frequency from the current one
          if kfreq <= kcenter then
          if kfreq >= kmin then
knewfreq  =         kcenter + kfactor * (kfreq - kmin)
          else
knewfreq  =         kfreq
          if kcut != 1 then
kamp      =         0
          endif
          endif
          else
          if kfreq <= kmax then
knewfreq  =         (kfreq - kcenter) / kfactor + kmin
          else
knewfreq  =         kfreq
          if kcut != 0 then
kamp      =         0
          endif
          endif
          endif
; Calculate the number of the new band/bin
          if knewfreq != kfreq then
knewndx   =         (floor(knewfreq / ifftres) - 1)
          else
knewndx   =         kndx
          endif
knewndx   limit     knewndx, 0, (ifftbins -1)  ; make sure we accidentally overstep the band/bin numbers
; Write the output frequency and amplitude to the output tables
          tabw      knewfreq, knewndx, ifng
          tabw      kamp, knewndx, ifnb
          loop_le   kndx, 1, ifftbins, loop
          endif
; Convert the tables back to f-signals and resynthesis them
          pvsftr    fsrc, ifnb, ifng
asyn      pvsynth   fsrc
aout      balance   asyn, adel

Output:
          xout      aout
          endop

          instr     1
          setksmps  1
ain       soundin   p4
kmin      init      50
kmax      init      5000
kcentre   init      p5
kcut      init      p6
kbypass   init      0
ifftsize  init      1024
aout      m_freqinverter ain, kmin, kmax, kcentre, kcut, kbypass, ifftsize
aout      =         aout *.3
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 2.757 "fox.wav"   500  0
i 1 + .     "fox.wav"   500  1
i 1 . .     "fox.wav"   1000 0
i 1 . .     "fox.wav"   1000 1
i 1 . .     "fox.wav"   200  0
i 1 . .     "fox.wav"   200  1
i 1 . 2     "beats.wav" 500  0
i 1 + .     "beats.wav" 200  0
i 1 . .     "beats.wav" 100  1
e
</CsScore>
</CsoundSynthesizer>

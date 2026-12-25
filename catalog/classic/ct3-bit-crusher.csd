<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-bit-crusher.csd: Fewer Bits, Fewer Samples
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    decimator, a, akk
          setksmps  1
ain, kbit, ksrate xin

kbits     =         2^kbit               ; Bit depth (1 to 16)
kfold     =         (sr/ksrate)          ; Sample rate
kin       downsamp  ain                  ; Convert to kr
kin       =         (kin + 32768)        ; Add DC to avoid (-)
kin       =         kin*(kbits / 65536)  ; Divide signal level
kin       =         int(kin)             ; Quantise
aout      upsamp    kin                  ; Convert to sr
aout      =         aout * (65536/kbits) - 32768 ; Scale and remove DC

a0ut      fold      aout, kfold          ; Resample

          xout      a0ut

          endop

          instr     1

kbet      init      8.5                  ; controller 10, 1 to 16
kser      init      27562.5              ; controller 11, 11025 to 44100

asig      diskin    "dl_break5.aif", 1, 0, 1
asig      =         asig*32768

aout      decimator asig, kbet, kser

          outs      aout/38102, aout/38102

          endin
</CsInstruments>
<CsScore>
i 1 0 36

e
</CsScore>
</CsoundSynthesizer>

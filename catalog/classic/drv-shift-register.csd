<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-shift-register.csd: Shift Register
; Unknown author. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kfreq     init      6                          ; Frequency, 1 to 10000
kprob     init      .1                         ; Bit 7 inversion, 0 to 1
kbutton   init      0                          ; Decimal

; Initialize shift register
; aval is 8bit integer(0-256)
aval      init      p4

; Trigger for bitshift
kpulse    metro     kfreq

; Display integer value and bit0 value of shift register
; Update display only when shift register is updated
kval      =         k(aval)

; checkbox - 0:off, non0:on

; Switch output (Decimal/Bit0)
; Value of shift register is scaled for audio output
; aval: 0 - 255
; Decimal:   aout = -12800 - 12800
; Bit0:      aout = -12800 or 12800

aout      =         (kbutton == 0 ? (aval-128)*100 : (aval&1)*25600-12800)

          outs      aout/13653, aout/13653

; Normalization for waveform display
aoutdisp  =         aout/0dbfs

; Bitshift
          if (kpulse == 1) then
krand     unirand   1
kinvflag  =         (krand < kprob ? 1 : 0)
abit0     =         aval&1
anewbit7  =         abit0 # kinvflag           ; If kinvflag=1, new bit7 is inverted bit0 (XOR)
aval      =         (aval>>1)  + anewbit7*128  ; bit shift
          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 30 185  ; the first value: 185 is 10111001
e
</CsScore>
</CsoundSynthesizer>

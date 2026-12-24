<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-risset-filter.csd: The Endless Filter Sweep
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    m_risset_int, a, akkikkiiii
ain, kstart_freq, kq, ioctave, kdirfac, kphs, iphs_shift, iiter, iwindow, irise xin

          if (iiter >= (ioctave-1)) goto Output

aband     m_risset_int ain, kstart_freq, kq, ioctave, kdirfac, kphs, iphs_shift, (iiter+1), iwindow, irise

; Start the real work
Output:
; Calculate the phasor for the amp modulator (always going forwards)
kphasor   wrap      (kphs  + (iphs_shift * iiter)), 0, 1
; calculate the phasor for the freq modulator (forwards or backwards
; depending on the direction up/down
kfphasor  wrap      (kphasor * kdirfac), 0, 1
kfm       table3    kfphasor*(ioctave/10), irise, 1, 0, 0
kfm       =         kfm * kstart_freq

; Calculate the amp modulator
kam       table3    kphasor, iwindow, 1, 0, 1

; Process the input by the bandpass filter
afilt     butterbp  ain*kam, kfm, kq
amix      =         (aband + afilt)
          xout      amix
          endop

          opcode    m_risset_filter, a, akkikkkii
ain, klevel, krate, ioctave, kcentre, kq, kdirection, iwindow, irise xin

; Limit the octave between 3 and 10 and make sure we only get int numbers
ioctave   limit     ceil(ioctave), 3, 10

; Calculate correct rate
krate     =         krate / ioctave

; Set the start frequency
kstart_freq =         kcentre * semitone(-ioctave/2 * 12)

; set up direction factor
          if kdirection < 0 then
kdirfac   =         -1
          else
kdirfac   =         1
          endif

; Set up the phasor and phase shift increments for the filters
kphs      phasor    krate
iphs_shift init      1/ioctave
afilt     m_risset_int ain, kstart_freq, kq, ioctave, kdirfac, kphs, iphs_shift, 0, iwindow, irise

; Scale the output

          xout      afilt * klevel
          endop

          instr     1
klevel    init      10                 ; output volume of the filter
krate     init      .1                 ; rate/tempo of the Risset glissando
ioctave   init      8                  ; Number of octaves to use
kcentre   init      660                ; Centre frequency of the glissando
kq        init      8                  ; Q-value or bandwidt of the filters
kdirection init      1                 ; Rising up, -1: going down
iwindow   init      1                  ; Stored Gaussian window
irise     init      2                  ; Stored exponential function
anoise    rand      1                  ; Generate random noise as audio in
afilt     m_risset_filter anoise, klevel, krate, ioctave, kcentre, kq, kdirection, iwindow, irise
aout      =         afilt + anoise*.1  ; Mix filter output and original input
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 20 6 1 1
f 2 0 16384 -5 1 16384 1024
i 1 0 40
e
</CsScore>
</CsoundSynthesizer>

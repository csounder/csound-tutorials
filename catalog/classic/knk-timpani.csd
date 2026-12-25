<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-timpani.csd: Timpani
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; these get replaced by _cslc_fillarrayoload, but are useful on the first pass
          opcode    fillarray, a[], aa
ain0, ain1 xin
aArr[]    init      2
aArr[0]   =         ain0
aArr[1]   =         ain1
          xout      aArr
          endop

          opcode    fillarray, a[], a
ain       xin
aArr[]    init      1
aArr[0]   =         ain
          xout      aArr
          endop

gi_mpft1  ftgen     0, 0, 512, 5, 1, 512, 0.0001  ; used in marb UDO

gi_timpharms[] fillarray 1.00, 1.51, 2.03, 2.88, 3.53, 4.01, 4.34, 4.77, 5.38, 5.77, 6.27, 6.74, 7.36, 7.73, 8.04, \
                      8.34, 8.87, 9.14, 9.44, 9.87, 10.30, 10.79, 11.42, 12.03, 12.75, 13.28, 13.95, 14.44, 14.77, \
                      15.23, 15.71, 16.16

gi_timpamps[] fillarray 0.00, -2.61, -10.5, -7.58, -21.1, -18.1, -3.45, -15.3, -10.5, -22.3, -11.4, -21.1, -21.9, \
                      -21.5, -26.5, -26.7, -26.5, -24.8, -27.2, -20.9, -31.1, -28.0, -24.2, -32.8, -25.3, -30.5, \
                      -29.4, -32.2, -29.4, -34.1, -32.3, -36.8

          opcode    timpani, a, iio
iamp0, ipit, iQ0 xin
iamp      =         iamp0
iQ        =         iQ0
iamp      limit     iamp, 0, 1.6
iQ        =         (iQ == 0 ? 249 : iQ)
kamp      =         iamp*5
kfrq      linseg    8000, 0.03, 4000
ares      pluck     kamp, kfrq, ipit, gi_mpft1, 4, 0.4152, 1.1373
ares      lowres    ares, linseg:k(1000, 0.01, 300), 10
ares0     mode      ares*ampdbfs(gi_timpamps[0]), ipit*gi_timpharms[0]*transeg:k(semitone(-0.5), 1, -2, semitone(0.08)), iQ
ares1     mode      ares*ampdbfs(gi_timpamps[1]), ipit*gi_timpharms[1], iQ
ares2     mode      ares*ampdbfs(gi_timpamps[2]), ipit*gi_timpharms[2], iQ
ares3     mode      ares*ampdbfs(gi_timpamps[3]), ipit*gi_timpharms[3], iQ
ares4     mode      ares*ampdbfs(gi_timpamps[4]), ipit*gi_timpharms[4], iQ
ares5     mode      ares*ampdbfs(gi_timpamps[5]), ipit*gi_timpharms[5], iQ
ares6     mode      ares*ampdbfs(gi_timpamps[6]), ipit*gi_timpharms[6], iQ
ares7     mode      ares*ampdbfs(gi_timpamps[7]), ipit*gi_timpharms[7], iQ
ares8     mode      ares*ampdbfs(gi_timpamps[8]), ipit*gi_timpharms[8], iQ
ares9     mode      ares*ampdbfs(gi_timpamps[9]), ipit*gi_timpharms[9], iQ
ares10    mode      ares*ampdbfs(gi_timpamps[10]), ipit*gi_timpharms[10], iQ
ares11    mode      ares*ampdbfs(gi_timpamps[11]), ipit*gi_timpharms[11], iQ
ares12    mode      ares*ampdbfs(gi_timpamps[12]), ipit*gi_timpharms[12], iQ
ares13    mode      ares*ampdbfs(gi_timpamps[13]), ipit*gi_timpharms[13], iQ
ares14    mode      ares*ampdbfs(gi_timpamps[14]), ipit*gi_timpharms[14], iQ
ares15    mode      ares*ampdbfs(gi_timpamps[15]), ipit*gi_timpharms[15], iQ
ares16    mode      ares*ampdbfs(gi_timpamps[16]), ipit*gi_timpharms[16], iQ
ares17    mode      ares*ampdbfs(gi_timpamps[17]), ipit*gi_timpharms[17], iQ
ares18    mode      ares*ampdbfs(gi_timpamps[18]), ipit*gi_timpharms[18], iQ
ares19    mode      ares*ampdbfs(gi_timpamps[19]), ipit*gi_timpharms[19], iQ
ares20    mode      ares*ampdbfs(gi_timpamps[20]), ipit*gi_timpharms[20], iQ
ares21    mode      ares*ampdbfs(gi_timpamps[21]), ipit*gi_timpharms[21], iQ
ares22    mode      ares*ampdbfs(gi_timpamps[22]), ipit*gi_timpharms[22], iQ
ares23    mode      ares*ampdbfs(gi_timpamps[23]), ipit*gi_timpharms[23], iQ
ares24    mode      ares*ampdbfs(gi_timpamps[24]), ipit*gi_timpharms[24], iQ
ares25    mode      ares*ampdbfs(gi_timpamps[25]), ipit*gi_timpharms[25], iQ
ares26    mode      ares*ampdbfs(gi_timpamps[26]), ipit*gi_timpharms[26], iQ
ares27    mode      ares*ampdbfs(gi_timpamps[27]), ipit*gi_timpharms[27], iQ
ares28    mode      ares*ampdbfs(gi_timpamps[28]), ipit*gi_timpharms[28], iQ
ares29    mode      ares*ampdbfs(gi_timpamps[29]), ipit*gi_timpharms[29], iQ
ares30    mode      ares*ampdbfs(gi_timpamps[30]), ipit*gi_timpharms[30], iQ
ares31    mode      ares*ampdbfs(gi_timpamps[31]), ipit*gi_timpharms[31], iQ

aout      sum       ares0, ares1, ares2, ares3, ares, ares5, ares6, ares7, ares8, ares9, ares10, ares11, ares12, \
                      ares13, ares14, ares15, ares16, ares17, ares18, ares19, ares20, ares21, ares22, ares23, ares24, \
                      ares25, ares26, ares27, ares28, ares29, ares30, ares31
aout      *=        expseg:a(1, 0.045, 0.75, 4, 0.75)*0.03125
aout      lpf18     aout, iamp*2500, iamp*0.5, iamp*0.5
aout      *=        linlin:i(iamp, 1, 3.7, 65, 130)
aout      clip      aout, 1, 1
          xout      aout
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15                          ; Reverb, 0 to 1
asig      timpani   iamp, icps
aL        =         asig
aR        =         asig
          outs      aL*.71, aR*.71
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                            ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*.71, aR*.71
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   2    36 90
i 1  1   2    36 75
i 1  1.5 2    43 85
i 1  2   2    36 80
i 1  3   2    31 100
i 1  3.5 2    36 90
i 1  4   2    40 75
i 1  4.5 2    43 85
i 1  5   3    48 80
i 1  6   5    24 100
i 99 0   13.5
e
</CsScore>
</CsoundSynthesizer>

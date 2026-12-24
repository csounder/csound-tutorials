<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hist-risset-additive-synthesis.csd: Partials from a Table, One Inside the Other
; Unknown author. From The Csound Catalog: Catalog 3.0: Historical. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Table that define harmonic number and strength of that harmonic
gitab1    ftgen     1, 0, 16, -2, 1, 1, 2, .8, 3, .6, 4, .4, 5, .2, 0, 0, 0, 0, 0, 0
gitab2    ftgen     2, 0, 16, -2, 1, 1, 2, .9, 3, .8, 4, .7, 5, .6, 6, .5, 7, .4, 8, .3
gitab2    ftgen     3, 0, 16, -2, 1, 1, 2, .5, 3, .25, 4, .125, 5, .0625, 6, .03125, 0, 0, 0, 0

gi_sine   ftgen     0, 0, 65537, 10, 1

          opcode    yi_add_table, a, ikko

itable, kenv, kpch, i_index xin

itablesize =         ftlen(itable)

ifreq     tablei    i_index, itable
iamp      tablei    i_index + 1, itable

kfreq     =         kpch * ifreq

          if (iamp > 0) then
asig      oscil3    iamp, kfreq, gi_sine
          else
asig      =         0
          endif

kcount    =         0
kenv_local =         kenv

loopStart:

kenv_local =         kenv_local * kenv

          loop_lt   kcount, 2, i_index + 2, loopStart

asig      =         asig * kenv_local

aout      =         asig

          if (i_index < itablesize - 2) then
anextsig  yi_add_table itable, kenv, kpch, i_index + 2
aout      =         aout + anextsig
          endif

          if (i_index == 0) then
aout      balance   aout, asig
          endif

          xout      aout

          endop

          instr     1  ; Example Instrument
ipch      =         cpspch(p4)
iamp      =         ampdb(p5)
itab      =         p6

kenv      linseg    0, p3 * .5, 1, p3 * .5, 0

aout      yi_add_table itab, kenv, ipch

aout      =         aout * iamp

          outs      aout/32768, aout/32768
          endin
</CsInstruments>
<CsScore>
i 1 0.0       8.5625   8.00 80 1
i 1 11.421875 8.5625   8.03 80 1
i 1 30.5625   9.78125  7.01 80 1
i 1 8.140625  9.78125  7.01 80 2
i 1 23.5      9.703125 7.03 80 2
i 1 1.078125  9.703125 7.03 80 3
i 1 17.84375  9.703125 8.00 80 3
e
</CsScore>
</CsoundSynthesizer>

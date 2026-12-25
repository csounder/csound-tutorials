<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-chorus-opcode.csd: A Chorus of Your Own Size
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    chorus, a, aio
ain, idepth, itop xin

idel      =         40
ihalf     =         (idel / 2)

klfo      lfo       ihalf * .3, 1 / (rnd(10) + 10), 1

klfo      =         klfo + ihalf

aout      vdelay3   ain, klfo, idel

          if idepth <= 1 goto end
a1        chorus    ain, (idepth - 1), 1
aout      =         aout + a1
end:

          if itop != 0 goto output

aout      =         aout + ain
aout      balance   aout, ain

output:

          xout      aout
          endop

          instr     1  ; untitled
p3        =         p3 + .3

iamp      =         ampdb(76)
ifreq     =         cpspch(p4)

kenv      adsr      .2, .1, .95, .3
aout      vco2      1, ifreq

aout      chorus    aout, 8
aout      butterlp  aout, ifreq * 8

aout      =         aout * kenv

aout      =         aout * iamp

          outs      aout/32768, aout/32768
          endin
</CsInstruments>
<CsScore>
i 1 0 2 8.00

i 1 0 2 8.04

i 1 0 2 8.07

e
</CsScore>
</CsoundSynthesizer>

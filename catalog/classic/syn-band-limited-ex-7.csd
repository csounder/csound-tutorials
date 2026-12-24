<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-ex-7.csd: Band Limits 7: Five or Ten Partials
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; low resolution sawtooth wave
i_        ftgen     300, 0, 256, 7, 1, 256, -1

ipna      =         1
istra     =         1
ipnb      =         2
istrb     =         1/2
ipnc      =         3
istrc     =         1/3
ipnd      =         4
istrd     =         1/4
ipne      =         5
istre     =         1/5
ipnf      =         6
istrf     =         1/6
ipng      =         7
istrg     =         1/7
ipnh      =         8
istrh     =         1/8
ipni      =         9
istri     =         1/9
ipnj      =         10
istrj     =         1/10
ipnk      =         11
istrk     =         1/11
ipnl      =         12
istrl     =         1/12
ipnm      =         13
istrm     =         1/13
ipnn      =         14
istrn     =         1/14
ipno      =         15
istro     =         1/15
ipnp      =         16
istrp     =         1/16

; creating our own sawtooth specifying only certain partials and strengths
i_        ftgen     400, 0, 256, -19, ipna, istra, 0, 0, ipnb, istrb, 0, 0, ipnc, istrc, 0, 0, ipnd, istrd, 0, 0, \
                      ipne, istre, 0, 0, ipnf, istrf, 0, 0, ipng, istrg, 0, 0, ipnh, istrh, 0, 0, ipni, istri, 0, 0, \
                      ipnj, 0, 0, 0, ipnk, 0, 0, 0, ipnl, 0, 0, 0, ipnm, 0, 0, 0, ipnn, 0, 0, 0, ipno, 0, 0, 0, ipnp, \
                      0, 0, 0

          instr     1

a2        oscil     p4, p5, p6

afilt1    butterhp  a2, 990
afilt2    butterhp  afilt1, 990

          outall    afilt2
          endin
</CsInstruments>
<CsScore>
i 1 0 2 .519 1000 300
i 1 3 2 .415 1000 400

e
</CsScore>
</CsoundSynthesizer>

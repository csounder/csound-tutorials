<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-kholomiov-satori-modern.csd: Satori
// Anton Kholomiov. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 8192, 10, 1.0)

// Anton Kholomiov

ir9:i = vco2init(8, 3)
rlft:i = ir9
gPort@global:i = 1
opcode FreePort():i
  xout gPort
  gPort = gPort + 1
endop

instr 21

endin

instr 20
  event_i "i", 19, 604800.0, 1.0e-2
endin

instr 19
  turnoff2 18, 0.0, 0.0
  exitnow
endin

instr 18
  ir1:i = 1.0
  ir2:i = 0.0
  ar0:a = noise(ir1, ir2)
  rl0:a init 0.0
  rl1:a init 0.0
  kr0:k = linseg:k(1.0, 30.0, 1.0, 12.5, 0.0, 1.0, 0.0)
  ar1:a = upsamp(kr0)
  ir10:i = 2.0
  ir11:i = 0.5
  ir12:i = 0.2
  kr0 = loopseg(ir10, ir2, 0.0, ir1, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2)
  ir14:i = 1.0e-3
  kr1:k = portk(kr0, ir14)
  ar2:a = upsamp(kr1)
  ar3:a = (0.5 * ar2)
  ir17:i = 50.0
  ir18:i = 0.25
  ar2 = oscil3:a(ir1, ir18, 2)
  ar4:a = (0.5 * ar2)
  ar2 = (0.5 + ar4)
  ar4 = (20.0 * ar2)
  ar2 = (25.0 + ar4)
  ar4 = bqrez(ar0, ir17, ar2, 2.0)
  ar5:a = balance(ar4, ar0)
  ar4 = (ar3 * ar5)
  ir27:i = 0.8888888888888888
  r28:i = 0.1
  kr0 = loopseg(ir27, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir11, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir12, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, r28, ir2)
  kr1 = portk(kr0, ir14)
  ar3 = upsamp(kr1)
  ar6:a = (0.7 * ar3)
  r32:i = 8.04
  kr0 = cpspch(r32)
  ar3 = upsamp(kr0)
  ar7:a = (ar3 / 2.0)
  ar8:a = bqrez(ar0, ar7, ar2, 2.0)
  ar2 = balance(ar8, ar0)
  ar8 = (ar6 * ar2)
  r38:i = 400.0
  ar2 = buthp(ar8, r38)
  ar6 = (ar4 + ar2)
  ar2 = (ar3 / 3.0)
  r42:i = 45.0
  ar8 = bqrez(ar0, ar2, r42, 2.0)
  ar9:a = bqrez(ar8, ar2, r42, 2.0)
  ar2 = balance(ar9, ar0)
  kr1 = (kr0 * 1.5)
  r47:i = 0.6153846153846154
  kr2:k = lpshold(r47, ir2, 0.0, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir1, ir1, ir2, ir1, ir11, ir1, ir2, ir1, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1, ir2, ir1)
  kr3:k = portk(kr2, ir14)
  kr2 = (kr1 * kr3)
  r51:i = 4.0
  kr1 = oscil3:k(ir1, r51, 2)
  kr3 = (0.5 * kr1)
  kr1 = (0.5 + kr3)
  kr3 = (kr2 * kr1)
  ar8 = moogladder(ar2, kr3, ir12)
  ar2 = (ar3 / 6.0)
  ar9 = bqrez(ar0, ar2, r42, 2.0)
  ar10:a = bqrez(ar9, ar2, r42, 2.0)
  ar2 = balance(ar10, ar0)
  ar9 = moogladder(ar2, kr3, ir12)
  ar2 = (0.5 * ar9)
  ar9 = (ar8 + ar2)
  ar2 = (ar3 / 4.0)
  ar8 = bqrez(ar0, ar2, r42, 2.0)
  ar10 = bqrez(ar8, ar2, r42, 2.0)
  ar2 = balance(ar10, ar0)
  ar8 = moogladder(ar2, kr3, ir12)
  ar2 = (0.5 * ar8)
  ar8 = bqrez(ar0, ar7, r42, 2.0)
  ar10 = bqrez(ar8, ar7, r42, 2.0)
  ar7 = balance(ar10, ar0)
  ar8 = moogladder(ar7, kr3, ir12)
  ar7 = (ar2 + ar8)
  ar2 = (0.5 * ar7)
  ar7 = (ar9 + ar2)
  ar2 = (ar3 / 1.5)
  ar8 = bqrez(ar0, ar2, r42, 2.0)
  ar9 = bqrez(ar8, ar2, r42, 2.0)
  ar2 = balance(ar9, ar0)
  ar8 = moogladder(ar2, kr3, ir12)
  ar2 = (ar7 + ar8)
  r83:i = 100.0
  ar7 = buthp(ar2, r83)
  r85:i = 350.0
  ar2 = moogladder(ar7, r85, r28)
  ar7 = (ar6 + ar2)
  r88:i = 30.0
  ar6 = buthp(ar7, r88)
  ar7 = (ar1 * ar6)
  kr1 = linseg:k(0.0, 140.0, 0.0, 10.0, 1.0, 35.0, 1.0, 5.0, 0.0, 1.0, 0.0)
  ar1 = upsamp(kr1)
  kr1 = vco2ft(ir11, 3)
  kr2 = oscilikt:k(ir1, ir11, kr1)
  kr1 = (0.5 * kr2)
  kr2 = (0.5 + kr1)
  ar6 = upsamp(kr2)
  r96:i = 5.0e-2
  kr1 = portk(kr2, r96)
  ar8 = upsamp(kr1)
  ar9 = (1.0 - ar8)
  ar10 = (ar9 * ar4)
  r100:i = 0.3
  r101:i = 0.8
  r102:i = 0.9
  r103:i = 0.6
  kr1 = loopseg(ir1, ir2, 0.0, ir1, ir1, ir2, ir2, ir2, ir1, ir2, ir2, r100, ir1, ir2, ir2, r101, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2, r102, ir1, ir2, ir2, r103, ir1, ir2, ir2)
  kr2 = portk(kr1, ir14)
  ar4 = upsamp(kr2)
  ar9 = (0.5 * ar4)
  ar4 = (ar9 * ar5)
  ar5 = (ar8 * ar4)
  ar4 = (ar10 + ar5)
  ar5 = (ar4 + ar2)
  ar2 = buthp(ar5, r88)
  ar4 = (ar1 * ar2)
  ar1 = (ar7 + ar4)
  kr1 = linseg:k(1.0, 55.0, 1.0, 10.0, 0.0, 1.0, 0.0)
  ar2 = upsamp(kr1)
  r115:i = 0.6666666666666666
  kr1 = loopseg(r115, ir2, 0.0, ir1, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr2 = portk(kr1, ir14)
  ar4 = upsamp(kr2)
  ar5 = (0.6 * ar4)
  ar4 = (2.0 * ar3)
  r120:i = 4.1666666666666664e-2
  r121:i = 1.5
  kr1 = lpshold(r120, ir2, 0.0, ir1, ir1, ir27, ir1, r121, ir1, ir1, ir1)
  kr2 = portk(kr1, ir14)
  ar7 = upsamp(kr2)
  ar8 = (ar4 * ar7)
  r125:i = 25.0
  ar4 = bqrez(ar0, ar8, r125, 2.0)
  ar9 = bqrez(ar4, ar8, r125, 2.0)
  ar4 = bqrez(ar9, ar8, r125, 2.0)
  ar8 = balance(ar4, ar0)
  ar4 = (ar5 * ar8)
  kr1 = loopseg(ir11, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir11, ir1, ir2, ir2, ir12, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr2 = portk(kr1, ir14)
  ar5 = upsamp(kr2)
  ar8 = (1.5 * ar5)
  ar5 = (ar3 * ar7)
  ar7 = bqrez(ar0, ar5, r125, 2.0)
  ar9 = bqrez(ar7, ar5, r125, 2.0)
  ar7 = bqrez(ar9, ar5, r125, 2.0)
  ar5 = balance(ar7, ar0)
  ar7 = (ar8 * ar5)
  ar8 = (0.75 * ar7)
  r141:i = 12000.0
  ar9, ar10 reverbsc ar7, ar7, r102, r141
  ar7 = (0.5 * ar9)
  ar9 = (0.5 * ar10)
  ar10 = (ar7 + ar9)
  ar7 = (0.25 * ar10)
  ar9 = (ar8 + ar7)
  ar7 = (ar4 + ar9)
  r151:i = 0.16666666666666666
  kr1 = loopseg(r151, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir11, ir2, ir2, ir1, ir12, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr2 = portk(kr1, ir14)
  ar4 = upsamp(kr2)
  ar8 = (2.5 * ar4)
  ar4 = (ar8 * ar5)
  ar5 = (0.5 * ar4)
  ar8, ar9 reverbsc ar4, ar4, r102, r141
  ar4 = (0.5 * ar8)
  ar8 = (0.5 * ar9)
  ar9 = (ar4 + ar8)
  ar4 = (0.5 * ar9)
  ar8 = (ar5 + ar4)
  kr1 = (1.5 * kr0)
  ar4 = moogladder(ar8, kr1, ir12)
  ar5 = (ar7 + ar4)
  r168:i = 6.25e-2
  kr2 = loopseg(r168, ir2, 0.0, ir2, ir1, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir2, ir2)
  kr3 = portk(kr2, ir14)
  ar4 = upsamp(kr3)
  ar7 = (2.0 * ar4)
  kr2 = linseg:k(0.0, 55.0, 1.0, 1.0, 1.0)
  ar4 = upsamp(kr2)
  ar8 = (1.0 - ar4)
  ar9 = oscil3:a(ir1, ir12, 2, 0.3)
  ar10 = (0.5 * ar9)
  ar9 = (0.5 + ar10)
  ar10 = (ar8 * ar9)
  ar8 = (ar4 * 1.0)
  ar4 = (ar10 + ar8)
  ar8 = (ar7 * ar4)
  kr2 = linseg:k(0.0, 4.0, 0.0, 8.0, 1.5, 1.0, 1.5)
  ar4 = upsamp(kr2)
  ar7 = (ar8 * ar4)
  kr2 = lpshold(ir11, ir2, 0.0, ir1, ir1, ir2, ir1, ir2, ir1, ir2, ir1)
  kr3 = portk(kr2, ir14)
  kr2 = portk(kr3, r28)
  ar4 = upsamp(kr2)
  ar8 = (ar3 * 4.0)
  ar3 = (1.0 * ar8)
  kr2 = (1.3333333333333333 * kr0)
  ar9 = oscil3:a(ir1, kr2, 2)
  ar10 = (50.0 * ar9)
  ar9 = (ar3 + ar10)
  r192:i = 156.0
  ar3 = bqrez(ar0, ar9, r192, 2.0)
  ar11:a = bqrez(ar3, ar9, r192, 2.0)
  ar3 = balance(ar11, ar0)
  kr0 = oscil3:k(ir1, r28, 2)
  kr3 = (0.5 * kr0)
  kr4:k = (0.5 + kr3)
  kr3 = (kr2 * kr4)
  kr2 = (kr1 + kr3)
  ar9 = moogladder(ar3, kr2, r100)
  ar3 = (ar4 * ar9)
  ar9 = (0.5 * ar3)
  ar11, ar12:a reverbsc ar3, ar3, r102, r141
  ar3 = (0.5 * ar11)
  ar11 = (0.5 * ar12)
  ar12 = (ar3 + ar11)
  ar3 = (0.5 * ar12)
  ar11 = (ar9 + ar3)
  ar3 = (ar7 * ar11)
  ar7 = (ar5 + ar3)
  ar3 = (ar2 * ar7)
  ar2 = (ar1 + ar3)
  kr1 = linseg:k(0.0, 30.0, 0.0, 12.5, 1.0, 1.0, 1.0)
  ar1 = upsamp(kr1)
  kr1 = linseg:k(0.0, 55.0, 0.0, 20.0, 1.0, 55.0, 1.0, 10.0, 0.5, 10.0, 1.2, 1.0, 1.2)
  ar3 = upsamp(kr1)
  ar5 = (1.1 * ar3)
  ar3 = (ar5 * 2.0)
  ar7 = oscil3:a(ir1, r28, 2, 0.2)
  ar9 = (0.5 * ar7)
  ar7 = (0.5 + ar9)
  ar9 = (ar3 * ar7)
  ar3 = (ar9 * ar11)
  ar7, ar9 pan2 ar3, ir11
  ar3 = (1.0 * ar7)
  kr1 = (550.0 * kr0)
  kr0 = (4200.0 + kr1)
  kr1 = (kr0 * 1.0)
  ar7 = moogladder(ar3, kr1, r28)
  ar3 = (1.0 - ar6)
  kr3 = linseg:k(1.0, 55.0, 1.0, 20.0, 0.0, 45.0, 0.0, 20.0, 0.7, 1.0, 0.7)
  ar11 = upsamp(kr3)
  kr3 = linseg:k(1.0, 195.0, 1.0, 10.0, 0.0, 1.0, 0.0)
  ar12 = upsamp(kr3)
  r13:a = (ar11 * ar12)
  ar11 = (ar3 * r13)
  ar3 = (ar11 * 0.3)
  r238:i = 0.26
  ar11 = oscil3:a(ir1, r238, 2, 0.1)
  ar12 = (0.5 * ar11)
  ar11 = (0.5 + ar12)
  ar12 = (ar3 * ar11)
  ar3 = (0.25 * ar8)
  ar14:a = (ar3 + ar10)
  ar3 = bqrez(ar0, ar14, r192, 2.0)
  r15:a = bqrez(ar3, ar14, r192, 2.0)
  ar3 = balance(r15, ar0)
  ar14 = moogladder(ar3, kr2, r100)
  ar3 = (ar4 * ar14)
  ar14 = (0.5 * ar3)
  r15, r16:a reverbsc ar3, ar3, r102, r141
  ar3 = (0.5 * r15)
  r15 = (0.5 * r16)
  r16 = (ar3 + r15)
  ar3 = (0.5 * r16)
  r15 = (ar14 + ar3)
  ar3 = (ar12 * r15)
  ar12, ar14 pan2 ar3, ir2
  ar3 = (0.6 * ar12)
  r16, ar17:a reverbsc ar12, ar14, r102, r141
  ar18:a = (ar12 + r16)
  ar12 = (0.4 * ar18)
  r16 = (ar3 + ar12)
  kr3 = (kr0 * 0.8)
  ar3 = moogladder(r16, kr3, r28)
  ar12 = (ar7 + ar3)
  ar3 = (ar6 * r13)
  ar6 = (ar3 * 0.3)
  ar3 = (ar6 * ar11)
  ar6 = (ar3 * r15)
  ar3, ar7 pan2 ar6, ir1
  ar6 = (0.6 * ar3)
  ar11, r15 reverbsc ar3, ar7, r102, r141
  r16 = (ar3 + ar11)
  ar3 = (0.4 * r16)
  ar11 = (ar6 + ar3)
  ar3 = moogladder(ar11, kr3, r28)
  ar6 = (ar12 + ar3)
  ar3 = (r13 * 0.63)
  kr4 = lpshold(ir10, ir2, 0.0, ir1, ir1, ir2, ir1, ir11, ir1, ir2, ir1, ir12, ir1, ir2, ir1, ir11, ir1, ir2, ir1)
  kr5:k = portk(kr4, ir14)
  r290:i = 1.0e-2
  kr4 = portk(kr5, r290)
  ar11 = upsamp(kr4)
  ar12 = (ar3 * ar11)
  ar3 = oscil3:a(ir1, ir12, 2, 0.12)
  r16 = (0.5 * ar3)
  ar3 = (0.5 + r16)
  r16 = (ar12 * ar3)
  ar3 = (0.5 * ar8)
  ar12 = (ar3 + ar10)
  ar3 = bqrez(ar0, ar12, r192, 2.0)
  ar18 = bqrez(ar3, ar12, r192, 2.0)
  ar3 = balance(ar18, ar0)
  ar12 = moogladder(ar3, kr2, r100)
  ar3 = (ar4 * ar12)
  ar12 = (0.5 * ar3)
  ar18, r19:a reverbsc ar3, ar3, r102, r141
  ar3 = (0.5 * ar18)
  ar18 = (0.5 * r19)
  r19 = (ar3 + ar18)
  ar3 = (0.5 * r19)
  ar18 = (ar12 + ar3)
  ar3 = (r16 * ar18)
  ar12, r16 pan2 ar3, ir18
  ar3 = (0.7 * ar12)
  ar18, r19 reverbsc ar12, r16, r102, r141
  r20:a = (ar12 + ar18)
  ar12 = (0.3 * r20)
  ar18 = (ar3 + ar12)
  kr4 = (kr0 * 0.85)
  ar3 = moogladder(ar18, kr4, r28)
  ar12 = (ar6 + ar3)
  ar3 = (r13 * 1.3)
  ar6 = (ar3 * ar11)
  ar3 = oscil3:a(ir1, ir11, 2, 0.15)
  ar11 = (0.5 * ar3)
  ar3 = (0.5 + ar11)
  ar11 = (ar6 * ar3)
  ar3 = (1.5 * ar8)
  ar6 = (ar3 + ar10)
  ar3 = bqrez(ar0, ar6, r192, 2.0)
  r13 = bqrez(ar3, ar6, r192, 2.0)
  ar3 = balance(r13, ar0)
  ar6 = moogladder(ar3, kr2, r100)
  ar3 = (ar4 * ar6)
  ar6 = (0.5 * ar3)
  r13, ar18 reverbsc ar3, ar3, r102, r141
  ar3 = (0.5 * r13)
  r13 = (0.5 * ar18)
  ar18 = (ar3 + r13)
  ar3 = (0.5 * ar18)
  r13 = (ar6 + ar3)
  ar3 = (ar11 * r13)
  r349:i = 0.75
  ar6, ar11 pan2 ar3, r349
  ar3 = (0.7 * ar6)
  r13, ar18 reverbsc ar6, ar11, r102, r141
  r20 = (ar6 + r13)
  ar6 = (0.3 * r20)
  r13 = (ar3 + ar6)
  ar3 = moogladder(r13, kr4, r28)
  ar6 = (ar12 + ar3)
  ar3 = (ar5 * 1.0)
  r362:i = 0.35
  ar12 = oscil3:a(ir1, r362, 2, 0.1)
  r13 = (0.5 * ar12)
  ar12 = (0.5 + r13)
  r13 = (ar3 * ar12)
  ar3 = (0.75 * ar8)
  ar12 = (ar3 + ar10)
  ar3 = bqrez(ar0, ar12, r192, 2.0)
  r20 = bqrez(ar3, ar12, r192, 2.0)
  ar3 = balance(r20, ar0)
  ar12 = moogladder(ar3, kr2, r100)
  ar3 = (ar4 * ar12)
  ar12 = (0.5 * ar3)
  r20, r21:a reverbsc ar3, ar3, r102, r141
  ar3 = (0.5 * r20)
  r20 = (0.5 * r21)
  r21 = (ar3 + r20)
  ar3 = (0.5 * r21)
  r20 = (ar12 + ar3)
  ar3 = (r13 * r20)
  ar12, r13 pan2 ar3, r103
  ar3 = (0.5 * ar12)
  r20, r21 reverbsc ar12, r13, r102, r141
  r22:a = (ar12 + r20)
  ar12 = (0.5 * r22)
  r20 = (ar3 + ar12)
  kr5 = (kr0 * 0.75)
  ar3 = moogladder(r20, kr5, r28)
  ar12 = (ar6 + ar3)
  r396:i = 8.0
  ar3 = oscil3:a(ir1, r396, 2)
  ar6 = (0.5 * ar3)
  ar3 = (0.5 + ar6)
  r400:i = 0.1111111111111111
  kr6:k = loopseg(r400, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr7:k = portk(kr6, ir14)
  ar6 = upsamp(kr7)
  r20 = (ar3 * ar6)
  ar6 = (ar5 * r20)
  r20 = (ar6 * 1.6)
  r406:i = 0.72
  ar6 = oscil3:a(ir1, r406, 2, 0.17)
  r22 = (0.5 * ar6)
  ar6 = (0.5 + r22)
  r22 = (r20 * ar6)
  r20 = (1.25 * ar8)
  r23:a = (r20 + ar10)
  r20 = bqrez(ar0, r23, r192, 2.0)
  r24:a = bqrez(r20, r23, r192, 2.0)
  r20 = balance(r24, ar0)
  r23 = moogladder(r20, kr2, r100)
  r20 = (ar4 * r23)
  r23 = (0.5 * r20)
  r24, r25:a reverbsc r20, r20, r102, r141
  r20 = (0.5 * r24)
  r24 = (0.5 * r25)
  r25 = (r20 + r24)
  r20 = (0.5 * r25)
  r24 = (r23 + r20)
  r20 = (r22 * r24)
  r428:i = 0.4
  r22, r23 pan2 r20, r428
  r20 = (0.5 * r22)
  r25, r26:a reverbsc r22, r23, r102, r141
  ar27:a = (r22 + r25)
  r22 = (0.5 * ar27)
  r25 = (r20 + r22)
  r20 = moogladder(r25, kr5, r28)
  r22 = (ar12 + r20)
  r440:i = 9.090909090909091e-2
  kr6 = loopseg(r440, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr7 = portk(kr6, ir14)
  ar12 = upsamp(kr7)
  r20 = (ar3 * ar12)
  ar12 = (ar5 * r20)
  r20 = (ar12 * 1.7)
  r446:i = 0.42
  ar12 = oscil3:a(ir1, r446, 2, 0.21)
  r25 = (0.5 * ar12)
  ar12 = (0.5 + r25)
  r25 = (r20 * ar12)
  ar12 = (1.75 * ar8)
  ar8 = (ar12 + ar10)
  ar10 = bqrez(ar0, ar8, r192, 2.0)
  ar12 = bqrez(ar10, ar8, r192, 2.0)
  ar8 = balance(ar12, ar0)
  ar0 = moogladder(ar8, kr2, r100)
  ar8 = (ar4 * ar0)
  ar0 = (0.5 * ar8)
  ar4, ar10 reverbsc ar8, ar8, r102, r141
  ar8 = (0.5 * ar4)
  ar4 = (0.5 * ar10)
  ar10 = (ar8 + ar4)
  ar4 = (0.5 * ar10)
  ar8 = (ar0 + ar4)
  ar0 = (r25 * ar8)
  ar4, ar10 pan2 ar0, r101
  ar0 = (0.25 * ar4)
  ar12, r20 reverbsc ar4, ar10, r102, r141
  r25 = (ar4 + ar12)
  ar4 = (0.75 * r25)
  ar12 = (ar0 + ar4)
  kr2 = (kr0 * 0.625)
  ar0 = moogladder(ar12, kr2, r28)
  ar4 = (r22 + ar0)
  r480:i = 0.18181818181818182
  kr6 = loopseg(r480, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2)
  kr7 = portk(kr6, ir14)
  ar0 = upsamp(kr7)
  ar12 = (ar3 * ar0)
  ar0 = (ar5 * ar12)
  ar12 = (ar0 * 1.5)
  ar0 = (ar12 * ar6)
  ar6 = (ar0 * r24)
  ar0, ar12 pan2 ar6, r100
  ar6 = (0.25 * ar0)
  r22, r24 reverbsc ar0, ar12, r102, r141
  r25 = (ar0 + r22)
  ar0 = (0.75 * r25)
  r22 = (ar6 + ar0)
  ar0 = moogladder(r22, kr2, r28)
  ar6 = (ar4 + ar0)
  kr6 = loopseg(r440, ir2, 0.0, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir1, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2, ir2, ir1, ir2, ir2)
  kr7 = portk(kr6, ir14)
  ar0 = upsamp(kr7)
  ar4 = (ar3 * ar0)
  ar0 = (ar5 * ar4)
  ar3 = (ar0 * 1.6)
  r504:i = 0.12
  ar0 = oscil3:a(ir1, r504, 2, 0.11)
  ar4 = (0.5 * ar0)
  ar0 = (0.5 + ar4)
  ar4 = (ar3 * ar0)
  ar0 = (ar4 * ar8)
  r510:i = 0.7
  ar3, ar4 pan2 ar0, r510
  ar0 = (0.15000000000000002 * ar3)
  ar5, ar8 reverbsc ar3, ar4, r102, r141
  r22 = (ar3 + ar5)
  ar3 = (0.85 * r22)
  ar5 = (ar0 + ar3)
  kr6 = (kr0 * 0.575)
  ar0 = moogladder(ar5, kr6, r28)
  ar3 = (ar6 + ar0)
  ar0 = (0.65 * ar3)
  ar5 = (1.0 * ar9)
  ar6 = moogladder(ar5, kr1, r28)
  ar5 = (0.6 * ar14)
  ar9 = (ar14 + ar17)
  ar14 = (0.4 * ar9)
  ar9 = (ar5 + ar14)
  ar5 = moogladder(ar9, kr3, r28)
  ar9 = (ar6 + ar5)
  ar5 = (0.6 * ar7)
  ar6 = (ar7 + r15)
  ar7 = (0.4 * ar6)
  ar6 = (ar5 + ar7)
  ar5 = moogladder(ar6, kr3, r28)
  ar6 = (ar9 + ar5)
  ar5 = (0.7 * r16)
  ar7 = (r16 + r19)
  ar9 = (0.3 * ar7)
  ar7 = (ar5 + ar9)
  ar5 = moogladder(ar7, kr4, r28)
  ar7 = (ar6 + ar5)
  ar5 = (0.7 * ar11)
  ar6 = (ar11 + ar18)
  ar9 = (0.3 * ar6)
  ar6 = (ar5 + ar9)
  ar5 = moogladder(ar6, kr4, r28)
  ar6 = (ar7 + ar5)
  ar5 = (0.5 * r13)
  ar7 = (r13 + r21)
  ar9 = (0.5 * ar7)
  ar7 = (ar5 + ar9)
  ar5 = moogladder(ar7, kr5, r28)
  ar7 = (ar6 + ar5)
  ar5 = (0.5 * r23)
  ar6 = (r23 + r26)
  ar9 = (0.5 * ar6)
  ar6 = (ar5 + ar9)
  ar5 = moogladder(ar6, kr5, r28)
  ar6 = (ar7 + ar5)
  ar5 = (0.25 * ar10)
  ar7 = (ar10 + r20)
  ar9 = (0.75 * ar7)
  ar7 = (ar5 + ar9)
  ar5 = moogladder(ar7, kr2, r28)
  ar7 = (ar6 + ar5)
  ar5 = (0.25 * ar12)
  ar6 = (ar12 + r24)
  ar9 = (0.75 * ar6)
  ar6 = (ar5 + ar9)
  ar5 = moogladder(ar6, kr2, r28)
  ar6 = (ar7 + ar5)
  ar5 = (0.15000000000000002 * ar4)
  ar7 = (ar4 + ar8)
  ar4 = (0.85 * ar7)
  ar7 = (ar5 + ar4)
  ar4 = moogladder(ar7, kr6, r28)
  ar5 = (ar6 + ar4)
  r590:i = 0.99
  ar4, ar6 reverbsc ar3, ar5, r590, r141
  ar7 = (ar3 + ar4)
  ar3 = (0.35 * ar7)
  ar4 = (ar0 + ar3)
  ar0 = (ar1 * ar4)
  ar3 = (ar2 + ar0)
  r598:i = 35.0
  ar0 = buthp(ar3, r598)
  ar3 = (1.2 * ar0)
  ar0 = clip(ar3, 0.0, 0dbfs)
  ar3 = (ar0 * 0.8)
  rl0 = ar3
  ar0 = (0.65 * ar5)
  ar3 = (ar5 + ar6)
  ar4 = (0.35 * ar3)
  ar3 = (ar0 + ar4)
  ar0 = (ar1 * ar3)
  ar1 = (ar2 + ar0)
  ar0 = buthp(ar1, r598)
  ar1 = (1.2 * ar0)
  ar0 = clip(ar1, 0.0, 0dbfs)
  ar1 = (ar0 * 0.8)
  rl1 = ar1
  ar0 = rl0
  ar1 = rl1
  outs ar0, ar1
endin
</CsInstruments>
<CsScore>
f 0 180

i 21 0.0 -1.0
i 20 0.0 -1.0
i 18 0.0 -1.0
</CsScore>
</CsoundSynthesizer>

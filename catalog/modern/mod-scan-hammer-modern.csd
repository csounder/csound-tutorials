<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scan-hammer-modern.csd: Where the Hammer Hits
// Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16, 10, 1)  // Sine Hammer
Tab11@global:i = ftgen(11, 0, 16, 10, 1, .5, .3, .2, .1, .01)  // Sawlike hammer
Tab111@global:i = ftgen(111, 0, 16, 10, 1, 0, .73, 0, .53, 0, .45, 0, .17, 0, .02, 0, .002)  // Pulselike hammer
Tab2@global:i = ftgen(2, 0, 16, -7, 8, 16, 8)  // Masses
Tab3@global:i = ftgen(3, 0, 0, -44, "string_with_extras-16.matrxT.txt")  // Spring matrices
Tab4@global:i = ftgen(4, 0, 16, -7, .07, 16, .07)  // Centering force, uniform initial centering
Tab5@global:i = ftgen(5, 0, 16, -7, .04, 16, .04)  // Damping, uniform damping
Tab6@global:i = ftgen(6, 0, 16, -7, .01, 16, .01)  // uniform initial velocity-displacement
Tab7@global:i = ftgen(7, 0, 16, -5, 15, 16, 1)  // Trajectories

instr scan
  a0:a init 0

  rate:i = 0.04
  mass:k = line:k(2, p3, 1)
  stiff:k = line:k(10, p3, 10)
  center:k = line:k(5, p3, 6)
  damp:k = line:k(1, p3, 2)
  pos:k = line:k(0.4, p3, 0.5)
  disp:k = line:k(0.01, p3, 0.02)

  // scanu2 init,irate,ifndisplace,ifnmass,ifnmatrix,ifncentr,ifndamp,kmass,kmtrxstiff,
  // kcentr, kdamp, ileft, iright, kpos, kdisplace, ain, idisp, id
  scanu2 p6, rate, 6, 2, 3, 4, 5, mass, stiff, center, damp, p8, p9, pos, p7, a0, 1, 2
  // ar scans kamp, kfreq, ifntraj, id
  a1:a = scans(ampdbfs(p4), cpspch(p5), 7, 2)
  a1 = dcblock2(a1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
i "scan" 0 3 -6 7.00 -1 .02 .5 .5  // pluck in middle
s
i "scan" 0 3 -6 7.00 -1 .02 .1 .1  // pluck at left
s
i "scan" 0 3 -6 7.00 -1 .02 .2 -.8  // 2plucks up left and down right
s
i "scan" 0 3 -6 7.00 1 .02 .2 .8  // sine hammer - ignore pluck position
s
i "scan" 0 3 -6 7.00 11 .02 .8 .2  // sawlike hammer - ignore pluck position
s
i "scan" 0 3 -6 7.00 111 .02 .1 .6  // pulselike hammer - ignore pluck position
e
</CsScore>
</CsoundSynthesizer>

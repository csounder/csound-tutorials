/* Where are the planets? After "Approximate Positions of the Planets", E. M. Standish, Jet Propulsion Laboratory: elements for 2000, and what they change in a century.
   name, color, a, e, L, longitude of the perihelion / rates */
export const PL=[['Mercury','#8b8f9c',.38709927,.20563593,252.2503235,77.45779628,.00000037,.00001906,149472.67411175,.16047689],['Venus','#d99a1c',.72333566,.00677672,181.9790995,131.60246718,.0000039,-.00004107,58517.81538729,.00268329],['Earth','#2f6fe0',1.00000261,.01671123,100.46457166,102.93768193,.00000562,-.00004392,35999.37244981,.32327364],['Mars','#d2452a',1.52371034,.0933941,-4.55343205,-23.94362959,.00001847,.00007882,19140.30268499,.44441088],['Jupiter','#b5713a',5.202887,.04838624,34.39644051,14.72847983,-.00011607,-.00013253,3034.74612775,.21252668],['Saturn','#a8923f',9.53667594,.05386179,49.95424423,92.59887831,-.0012506,-.00050991,1222.49362201,-.41897216],['Uranus','#3aa6a0',19.18916464,.04725744,313.23810451,170.9542763,-.00196176,-.00004397,428.48202785,.40805281],['Neptune','#4b56c8',30.06992276,.00859048,-55.12002969,44.96476227,.00026291,.00005105,218.45945325,-.32241464]];
const R=Math.PI/180,K=.9856076686,mod=(x,n)=>((x%n)+n)%n;
/* day 0 is January 1, 2000, noon */
export const day=s=>(Date.parse(s+'T12:00:00Z')-Date.UTC(2000,0,1,12))/864e5,iso=d=>new Date(Date.UTC(2000,0,1,12)+d*864e5).toISOString().slice(0,10);
/* longitude seen from the Sun in degrees, distance, and how many degrees it moves in a day */
export function where(p,d){const q=PL[p],T=Math.max(-20,Math.min(20,d/36525)),a=q[2]+q[6]*T,e=q[3]+q[7]*T,w=q[5]+q[9]*T,M=mod(q[4]+q[8]*d/36525-w,360)*R;let E=M+e*Math.sin(M);for(let i=0;i<6;i++)E-=(E-e*Math.sin(E)-M)/(1-e*Math.cos(E));const r=a*(1-e*Math.cos(E)),v=2*Math.atan2(Math.sqrt(1+e)*Math.sin(E/2),Math.sqrt(1-e)*Math.cos(E/2));return{lon:mod(v/R+w,360),r,w:K*Math.sqrt(a*(1-e*e))/(r*r)}}
/* Saturn at its slowest is the lowest tone. Kepler wrote it as a G */
const s=PL[5];export const LOW=K*Math.sqrt(s[2]*(1-s[3]*s[3]))/(s[2]*(1+s[3]))**2,OCT=[-4,-3,-3,-3,-1,0,1,1];
export const hz=(p,d,base=98,oct=OCT[p])=>base*where(p,d).w/LOW*2**oct,key=f=>69+12*Math.log2(f/440);

ods graphics on;
data work.actg320_raw;
input time censor tx sex ivdrug karnof age cd4 priorzdv;
datalines;
41 0 0 0 1 90 23 78 6.4
41 0 0 0 1 70 32 235 14.1
352 0 1 0 1 100 41 190 11.5
111 1 1 1 1 80 34 236 4.6
224 1 1 0 1 100 31 48 11.4
40 0 0 0 1 70 21 260 9.7
33 0 0 0 0 80 48 253 7.4
133 1 0 1 1 80 30 142 11.7
150 0 0 1 0 90 39 261 6.1
210 1 1 0 1 80 40 144 17.4
212 1 1 1 0 70 40 186 11.6
149 0 0 1 1 90 32 190 14.8
204 0 0 0 1 80 25 26 7.6
178 0 1 1 0 70 27 78 7.5
233 0 1 0 0 100 27 25 0.6
21 0 0 1 0 90 37 116 10.6
321 1 1 1 1 80 24 9 6.3
250 1 0 0 1 100 45 137 0.3
350 0 0 1 1 100 27 86 0.1
51 0 0 1 0 80 25 31 20.0
26 0 0 0 0 100 26 267 15.6
333 1 1 1 0 90 40 26 18.6
295 1 1 1 1 70 43 233 4.5
73 1 0 0 0 90 48 136 18.3
156 0 0 1 1 90 40 113 2.2
106 1 0 0 0 80 43 169 5.0
188 0 1 1 1 100 46 273 17.9
33 0 0 0 1 80 32 41 14.5
94 1 0 0 0 80 31 74 18.0
35 1 0 0 0 70 22 188 5.2
216 1 0 0 0 70 21 19 19.3
343 0 0 1 0 80 23 106 7.6
192 0 1 0 1 90 49 146 1.3
184 0 1 1 1 70 45 213 0.8
285 0 1 1 1 70 37 291 5.6
314 0 0 0 1 70 36 105 7.4
22 0 0 0 1 80 50 255 15.2
283 1 1 0 1 80 50 120 12.8
76 0 0 0 1 70 40 169 9.2
225 0 0 0 1 70 31 107 7.8
239 0 1 0 1 80 50 237 3.3
198 0 0 0 1 90 25 239 11.3
316 1 1 1 1 80 36 100 6.9
336 1 1 0 0 90 39 269 9.0
140 0 0 0 1 70 25 54 5.1
97 0 1 1 1 100 28 102 2.8
163 1 0 1 1 70 20 206 11.2
276 0 0 1 1 70 24 133 15.5
22 0 1 1 1 80 41 300 5.9
348 1 0 1 1 90 40 52 10.8
224 0 0 0 1 100 35 235 0.6
285 0 1 0 1 70 32 252 2.8
148 0 0 0 0 90 23 296 11.7
263 0 0 1 1 100 43 235 5.4
220 0 0 0 1 70 28 142 9.8
51 1 1 1 1 90 38 137 2.8
175 0 0 0 1 100 26 86 3.4
344 1 0 0 0 90 41 213 12.0
300 0 1 1 1 80 28 194 17.6
238 0 1 1 0 90 31 127 16.8
184 0 1 1 0 90 24 157 9.9
63 0 0 1 0 90 40 300 0.4
127 0 0 1 1 70 38 75 6.0
251 0 0 0 0 100 45 275 4.3
362 0 0 1 0 100 42 111 13.6
244 0 0 0 0 90 33 121 3.6
272 0 1 1 1 80 42 253 6.4
104 0 1 0 0 90 34 290 12.8
258 0 1 1 0 80 40 186 16.3
30 0 0 1 0 100 35 75 0.9
232 0 0 1 0 90 30 244 20.0
165 0 0 1 1 70 46 150 7.5
272 0 1 1 1 80 40 254 3.1
118 0 1 1 0 70 45 22 10.3
299 0 1 1 1 70 20 25 4.9
331 0 1 0 1 80 40 44 5.5
361 0 0 0 0 80 47 20 10.8
355 1 0 0 1 90 47 156 4.8
37 0 1 1 0 100 38 269 1.1
235 0 0 1 1 70 20 200 15.3
263 0 0 0 0 100 26 79 16.1
238 1 0 0 0 80 47 64 3.4
29 1 1 0 1 80 49 27 9.4
63 1 0 1 1 90 49 28 18.4
25 1 0 0 1 90 29 86 12.5
181 0 0 1 1 80 24 61 9.3
342 0 0 1 1 100 50 141 19.4
169 1 1 1 0 80 39 160 15.0
146 0 1 1 0 100 29 2 8.3
157 0 1 0 1 80 45 294 3.8
;
run;

data work.actg320;
set work.actg320_raw;
priorzdv_log = log(priorzdv);
cd4_sqrt = sqrt(cd4);
run;


proc phreg data=actg320;
class tx sex ivdrug karnof / ref=first;
model time*censor(0) = tx age sex ivdrug karnof cd4_sqrt priorzdv_log tx*priorzdv_log tx*age tx*karnof tx*cd4_sqrt tx*sex  tx*ivdrug / type3 ties=efron;
hazardratio tx / diff=ref;
run;
* only one significant interaction: tx*priorzdv_log;

proc phreg data=actg320;
class tx sex ivdrug karnof / ref=first;
model time*censor(0) = tx age sex ivdrug karnof cd4_sqrt priorzdv_log tx*priorzdv_log / type3 ties=efron;
hazardratio tx / diff=ref;
run;
* ivdrug p-value: 0.11, sex p-value: 0.61;

proc phreg data=actg320 plots=cumhaz;
class tx karnof / ref=first;
model time*censor(0) = tx age karnof cd4_sqrt priorzdv_log tx*priorzdv_log / type3 ties=efron;
hazardratio tx / diff=ref cl=wald;
run;
* final model. The remaining variable are significant to predicting
the outcome variable;


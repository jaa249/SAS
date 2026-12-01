ods graphics on;
DATA  gtsg;
INFILE  datalines firstobs=2;
INPUT obs t trt c;
drop obs;
datalines;
obs t trt c
1 122 1 1
2 268 0 1
3 235 1 1
4 19 0 1
5 16 1 1
6 23 0 1
7 170 1 0
8 38 0 1
9 301 1 0
10 220 0 1
11 1127 1 1
12 493 0 1
13 51 1 1
14 97 0 0
15 64 1 1
16 259 0 1
17 243 1 1
18 20 0 1
19 347 1 1
20 99 0 1
21 186 1 1
22 400 0 1
23 88 1 1
24 191 0 0
25 397 1 1
26 985 0 1
27 167 1 1
28 46 0 1
29 16 1 1
30 366 0 1
31 629 1 1
32 302 0 1
33 265 1 1
34 463 0 0
35 197 1 1
36 20 0 1
37 317 1 0
38 436 0 1
39 151 1 1
40 10 0 1
41 60 1 1
42 20 0 1
43 46 1 1
44 128 0 0
45 30 1 1
46 204 0 0
47 518 1 0
48 86 0 1
49 138 1 0
50 795 0 1
51 63 1 1
52 71 0 1
53 271 1 1
54 6 0 1
55 143 1 1
56 769 0 1
57 222 1 1
58 286 0 1
59 694 1 1
60 523 0 1
61 154 1 1
62 32 0 1
63 24 1 1
64 63 0 1
65 129 1 1
66 5 0 1
67 37 1 1
68 11 0 0
69 290 1 1
70 77 0 1
71 140 1 1
72 477 0 0
73 193 1 1
74 27 0 1
75 130 1 1
76 446 0 1
77 12 1 0
78 192 0 1
79 240 1 1
80 192 0 0
81 602 1 1
82 80 0 1
83 59 1 1
84 195 0 1
85 124 1 1
86 422 0 0
87 579 1 0
88 431 0 1
89 82 1 1
90 114 0 1
;
run;

proc phreg data=gtsg;
class trt / ref=first;
model t*c(0) = trt/ ties=efron;
hazardratio trt / diff=ref;
run;

proc phreg data=gtsg;
model t*c(0) = trt t_trt / risklimits ties=efron;
t_trt = trt*log(t);
proportionality_test: test t_trt;
run;


data gtsgfix;
set gtsg;
if trt = 1 AND t le 254 then Z1 = 1;
	else Z1 = 0;
if trt = 1 AND t > 254 then Z2 = 1;
	else Z2 = 0;

run;

proc phreg data=gtsgfix;
class Z1 Z2 / ref=first;
model t*c(0) = Z1 Z2 / risklimits ties=efron;
run;

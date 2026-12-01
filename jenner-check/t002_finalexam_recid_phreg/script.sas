ods graphics on;
data work.Recid;
input fin week arrest race age wexp mar paro educ prio;
datalines;
1 52 0 1 25 1 1 1 4 1
1 19 1 0 29 0 1 0 5 10
0 52 0 0 31 0 1 0 5 10
1 26 1 1 31 0 0 0 3 0
1 52 0 0 38 1 1 0 6 8
0 13 1 0 32 0 0 0 4 3
1 52 0 1 36 1 0 0 4 7
1 52 0 0 36 0 0 1 3 9
0 52 0 0 23 1 0 0 4 10
1 52 0 0 36 0 0 0 4 0
0 52 0 0 33 1 0 1 5 8
0 52 0 1 36 0 1 0 5 1
0 52 0 0 32 0 0 1 2 2
1 52 0 0 27 0 1 0 2 6
0 36 1 0 41 1 1 1 5 3
1 52 0 0 29 1 1 0 5 5
0 52 0 0 44 0 0 0 4 4
0 52 0 1 43 0 1 1 5 2
1 52 0 1 21 1 0 0 5 1
0 52 0 1 21 0 0 1 2 7
1 52 0 1 38 0 0 0 2 2
0 21 1 1 39 1 0 1 5 8
1 48 1 0 27 0 0 0 6 8
0 52 0 1 22 1 1 1 6 4
0 49 1 1 25 0 1 1 2 2
1 5 1 1 24 0 0 1 6 10
1 52 0 0 33 0 0 1 5 0
1 52 0 1 26 0 1 0 4 2
0 52 0 1 27 0 0 0 2 4
0 10 1 1 19 1 1 0 2 9
0 52 0 1 43 1 1 0 4 9
1 46 1 0 35 0 0 0 2 0
0 52 0 1 33 0 0 0 5 4
0 52 0 0 40 0 1 1 2 4
0 52 0 0 42 1 1 1 2 7
0 48 1 0 21 0 1 1 4 9
1 41 1 0 34 1 0 0 5 4
1 52 0 1 33 0 0 1 2 7
0 6 1 1 27 1 0 0 2 9
1 10 1 1 23 1 0 1 3 7
0 52 0 0 34 1 1 1 3 6
0 52 0 1 19 1 1 1 2 3
1 50 1 1 30 0 1 1 6 1
1 52 0 0 27 0 0 1 3 3
1 52 0 0 43 1 1 0 5 8
0 40 1 0 42 1 1 0 4 7
0 52 0 0 34 1 1 1 4 4
1 52 0 1 39 0 1 1 6 10
0 30 1 0 25 1 0 1 4 7
0 32 1 0 21 0 1 0 4 3
0 28 1 0 42 1 1 1 6 3
0 29 1 1 27 1 0 0 2 4
1 52 0 1 28 0 0 0 5 7
0 52 0 1 35 1 1 0 2 3
0 14 1 1 21 0 0 0 3 9
1 52 0 0 39 1 1 0 2 1
0 52 0 1 27 0 0 0 6 4
1 34 1 0 34 0 0 0 5 10
0 24 1 1 40 1 0 1 3 10
0 52 0 1 20 1 1 1 5 3
0 52 0 0 34 0 1 0 3 7
1 19 1 0 38 1 0 0 5 6
0 47 1 1 20 0 0 0 5 0
1 50 1 1 41 1 0 0 3 5
1 17 1 0 28 1 1 1 5 2
1 11 1 0 30 1 0 0 5 5
1 52 0 0 20 1 0 1 6 7
1 52 0 0 39 1 0 1 2 6
0 52 0 1 25 0 1 1 4 5
1 44 1 1 28 0 0 0 3 1
1 52 0 1 44 1 1 1 3 7
1 16 1 0 38 0 1 1 5 5
0 43 1 1 43 0 0 1 2 10
1 52 0 0 32 0 0 1 6 1
1 18 1 1 24 0 0 1 5 9
0 48 1 1 28 1 1 1 4 4
0 52 0 0 26 0 1 0 4 1
0 30 1 0 39 0 1 0 2 0
0 52 0 1 30 0 1 0 2 0
0 52 0 0 30 0 1 1 2 1
1 52 0 0 20 1 1 0 2 3
0 21 1 0 29 1 1 0 6 4
1 9 1 1 21 1 0 1 6 2
0 52 0 1 41 1 1 1 4 6
1 52 0 1 32 0 1 0 5 6
1 52 0 0 32 0 0 1 6 5
0 52 0 0 20 0 1 0 6 9
0 52 0 0 30 1 0 0 2 1
0 52 0 1 23 0 1 1 2 9
0 52 0 0 38 1 0 1 3 9
;
run;


proc phreg data=work.recid;
class fin race wexp mar / ref=first;
model week*arrest(0) = fin age prio race wexp mar educ / type3 risklimits ties=efron;
hazardratio fin / cl=wald;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin age prio / type3 risklimits ties=efron;
hazardratio fin / cl=wald;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin age prio aget / type3 risklimits ties=efron;
aget = age*log(week);
hazardratio fin / cl=wald;
proportionality_test: test aget;
run;


* Model fixing;
proc phreg data=work.recid;
class fin race wexp mar / ref=first;
model week*arrest(0) = fin age prio race wexp mar educ / type3 risklimits ties=efron;
run;

proc phreg data=work.recid;
class fin race mar / ref=first;
model week*arrest(0) = fin age prio race mar educ / type3 risklimits ties=efron;
run;

proc phreg data=work.recid;
class fin mar / ref=first;
model week*arrest(0) = fin age prio mar educ / type3 risklimits ties=efron;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin age prio / type3 risklimits ties=efron;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin prio age2 age3/ type3 risklimits ties=efron;
age2 = age**2;
age3 = age**3;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin age prio agef/ type3 risklimits ties=efron;
agef= age*fin;
agep= age*prio;
finp= fin*prio;
run;

proc phreg data=work.recid;
class fin / ref=first;
model week*arrest(0) = fin prio age2 age3 / type3 risklimits ties=efron;
age2 = age**2;
age3 = age**3;
hazardratio fin / diff=ref;
run;

options obs=100;

/* Mock dataset: 50 subjects with continuous exposure (age) and
   a continuous outcome (score), used to exercise the RCS_Reg
   restricted cubic spline computation from RCS_Reg v1.50.sas. */

data study;
  input age score sex;
  datalines;
22  45  1
25  48  0
27  51  1
30  53  0
32  55  1
35  58  0
37  60  1
39  62  0
41  64  1
43  65  0
45  67  1
47  68  0
49  70  1
51  71  0
53  72  1
55  73  0
57  74  1
59  74  0
61  75  1
63  75  0
65  74  1
67  73  0
69  72  1
71  71  0
73  69  1
75  67  0
77  65  1
79  62  0
81  59  1
83  56  0
28  49  1
33  54  0
38  61  1
43  65  0
48  69  1
53  72  0
58  74  1
63  75  0
68  72  1
73  69  0
78  64  1
83  56  0
30  52  1
40  63  0
50  71  1
60  75  0
70  71  1
80  61  0
26  47  1
44  66  0
;
run;

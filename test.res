
–––––––––– gc_init ––––––––––
Initial space size in words: 2
––––––––––––––––––––––––––––––

–––––––––– gc_collect ––––––––––
from begin: 632464
from end:   632480
to begin:   632496
to end:     632512
free_ptr:   632464
Starting heap:
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
Scanning to-space...
  to begin: 632496
  free_ptr: 632496
Resulting heap:
Reallocating spaces:
  requested words:      2
  current space words:  2
  new space words:      4
  to_space begin:       632464
  to_space end:         632480
  from_space begin:     632496
  from_space end:       632512
  free_ptr:             632496
from begin: 632496
from end:   632512
to begin:   632528
to end:     632560
free_ptr:   632496
Starting heap:
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
Scanning to-space...
  to begin: 632528
  free_ptr: 632528
Resulting heap:
––––––––––––––––––––––––––––––––

–––––––––– gc_collect ––––––––––
from begin: 632528
from end:   632560
to begin:   632576
to end:     632608
free_ptr:   632544
Starting heap:
  PTR: 632528 --> 2
  PTR: 632536 --> 69376
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 0 or 0
  PTR: 140262719322784
    no heap ptr of value: 10 or 20
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632576
  free_ptr: 632576
Resulting heap:
––––––––––––––––––––––––––––––––

–––––––––– gc_collect ––––––––––
from begin: 632576
from end:   632608
to begin:   632528
to end:     632560
free_ptr:   632592
Starting heap:
  PTR: 632576 --> 2
  PTR: 632584 --> 0
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 10 or 20
  PTR: 140262719322784
    no heap ptr of value: 10 or 20
  PTR: 140262719322776
    OBJ PTR: 632577
    OBJ PTR: 632576 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632576 -> 632529
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632528
  free_ptr: 632544
  PTR: 632528
    no heap ptr of value: 1 or 2
  PTR: 632536
    no heap ptr of value: 0 or 0
Resulting heap:
  PTR: 632528 --> 2
  PTR: 632536 --> 0
Reallocating spaces:
  requested words:      2
  current space words:  4
  new space words:      8
  to_space begin:       632576
  to_space end:         632608
  from_space begin:     632528
  from_space end:       632560
  free_ptr:             632544
from begin: 632528
from end:   632560
to begin:   632624
to end:     632688
free_ptr:   632544
Starting heap:
  PTR: 632528 --> 2
  PTR: 632536 --> 0
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 10 or 20
  PTR: 140262719322784
    no heap ptr of value: 10 or 20
  PTR: 140262719322776
    OBJ PTR: 632529
    OBJ PTR: 632528 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632528 -> 632625
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632624
  free_ptr: 632640
  PTR: 632624
    no heap ptr of value: 1 or 2
  PTR: 632632
    no heap ptr of value: 0 or 0
Resulting heap:
  PTR: 632624 --> 2
  PTR: 632632 --> 0
––––––––––––––––––––––––––––––––

–––––––––– gc_collect ––––––––––
from begin: 632624
from end:   632688
to begin:   632704
to end:     632768
free_ptr:   632672
Starting heap:
  PTR: 632624 --> 2
  PTR: 632632 --> 0
  PTR: 632640 --> 2
  PTR: 632648 --> 20
  PTR: 632656 --> 2
  PTR: 632664 --> 0
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322784
    OBJ PTR: 632641
    OBJ PTR: 632640 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632640 -> 632705
  PTR: 140262719322776
    OBJ PTR: 632625
    OBJ PTR: 632624 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632624 -> 632721
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    OBJ PTR: 632657
    OBJ PTR: 632656 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632656 -> 632737
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632704
  free_ptr: 632752
  PTR: 632704
    no heap ptr of value: 1 or 2
  PTR: 632712
    no heap ptr of value: 10 or 20
  PTR: 632720
    no heap ptr of value: 1 or 2
  PTR: 632728
    no heap ptr of value: 0 or 0
  PTR: 632736
    no heap ptr of value: 1 or 2
  PTR: 632744
    no heap ptr of value: 0 or 0
Resulting heap:
  PTR: 632704 --> 2
  PTR: 632712 --> 20
  PTR: 632720 --> 2
  PTR: 632728 --> 0
  PTR: 632736 --> 2
  PTR: 632744 --> 0
Reallocating spaces:
  requested words:      2
  current space words:  8
  new space words:      16
  to_space begin:       632624
  to_space end:         632688
  from_space begin:     632704
  from_space end:       632768
  free_ptr:             632752
from begin: 632704
from end:   632768
to begin:   632784
to end:     632912
free_ptr:   632752
Starting heap:
  PTR: 632704 --> 2
  PTR: 632712 --> 20
  PTR: 632720 --> 2
  PTR: 632728 --> 0
  PTR: 632736 --> 2
  PTR: 632744 --> 0
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322784
    OBJ PTR: 632705
    OBJ PTR: 632704 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632704 -> 632785
  PTR: 140262719322776
    OBJ PTR: 632721
    OBJ PTR: 632720 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632720 -> 632801
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    OBJ PTR: 632737
    OBJ PTR: 632736 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632736 -> 632817
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632784
  free_ptr: 632832
  PTR: 632784
    no heap ptr of value: 1 or 2
  PTR: 632792
    no heap ptr of value: 10 or 20
  PTR: 632800
    no heap ptr of value: 1 or 2
  PTR: 632808
    no heap ptr of value: 0 or 0
  PTR: 632816
    no heap ptr of value: 1 or 2
  PTR: 632824
    no heap ptr of value: 0 or 0
Resulting heap:
  PTR: 632784 --> 2
  PTR: 632792 --> 20
  PTR: 632800 --> 2
  PTR: 632808 --> 0
  PTR: 632816 --> 2
  PTR: 632824 --> 0
––––––––––––––––––––––––––––––––
RT_CAPTURE START 140262719322624
sp: 140262719322624  fp: 140262719322736

–––––––––– gc_collect ––––––––––
from begin: 632784
from end:   632912
to begin:   632928
to end:     633056
free_ptr:   632864
Starting heap:
  PTR: 632784 --> 2
  PTR: 632792 --> 20
  PTR: 632800 --> 2
  PTR: 632808 --> 0
  PTR: 632816 --> 2
  PTR: 632824 --> 0
  PTR: 632832 --> 2
  PTR: 632840 --> 75264
  PTR: 632848 --> 2
  PTR: 632856 --> 67072
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322784
    OBJ PTR: 632785
    OBJ PTR: 632784 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632784 -> 632929
  PTR: 140262719322776
    OBJ PTR: 632801
    OBJ PTR: 632800 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632800 -> 632945
  PTR: 140262719322768
    no heap ptr of value: 33536 or 67072
  PTR: 140262719322760
    OBJ PTR: 632833
    OBJ PTR: 632832 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632832 -> 632961
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    OBJ PTR: 632817
    OBJ PTR: 632816 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632816 -> 632977
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 34969 or 69938
  PTR: 140262719322720
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322712
    OBJ PTR: 632849
    OBJ PTR: 632848 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632848 -> 632993
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 0 or 0
  PTR: 140262719322688
    no heap ptr of value: 0 or 0
  PTR: 140262719322680
    no heap ptr of value: 0 or 0
  PTR: 140262719322672
    no heap ptr of value: 0 or 0
  PTR: 140262719322664
    no heap ptr of value: 0 or 0
  PTR: 140262719322656
    no heap ptr of value: 0 or 0
  PTR: 140262719322648
    no heap ptr of value: 0 or 0
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 0 or 0
  PTR: 140262719322624
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632928
  free_ptr: 633008
  PTR: 632928
    no heap ptr of value: 1 or 2
  PTR: 632936
    no heap ptr of value: 10 or 20
  PTR: 632944
    no heap ptr of value: 1 or 2
  PTR: 632952
    no heap ptr of value: 0 or 0
  PTR: 632960
    no heap ptr of value: 1 or 2
  PTR: 632968
    no heap ptr of value: 37632 or 75264
  PTR: 632976
    no heap ptr of value: 1 or 2
  PTR: 632984
    no heap ptr of value: 0 or 0
  PTR: 632992
    no heap ptr of value: 1 or 2
  PTR: 633000
    no heap ptr of value: 33536 or 67072
Resulting heap:
  PTR: 632928 --> 2
  PTR: 632936 --> 20
  PTR: 632944 --> 2
  PTR: 632952 --> 0
  PTR: 632960 --> 2
  PTR: 632968 --> 75264
  PTR: 632976 --> 2
  PTR: 632984 --> 0
  PTR: 632992 --> 2
  PTR: 633000 --> 67072
Reallocating spaces:
  requested words:      66
  current space words:  16
  new space words:      128
  to_space begin:       632784
  to_space end:         632912
  from_space begin:     632928
  from_space end:       633056
  free_ptr:             633008
from begin: 632928
from end:   633056
to begin:   633072
to end:     634096
free_ptr:   633008
Starting heap:
  PTR: 632928 --> 2
  PTR: 632936 --> 20
  PTR: 632944 --> 2
  PTR: 632952 --> 0
  PTR: 632960 --> 2
  PTR: 632968 --> 75264
  PTR: 632976 --> 2
  PTR: 632984 --> 0
  PTR: 632992 --> 2
  PTR: 633000 --> 67072
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322784
    OBJ PTR: 632929
    OBJ PTR: 632928 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632928 -> 633073
  PTR: 140262719322776
    OBJ PTR: 632945
    OBJ PTR: 632944 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632944 -> 633089
  PTR: 140262719322768
    no heap ptr of value: 33536 or 67072
  PTR: 140262719322760
    OBJ PTR: 632961
    OBJ PTR: 632960 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632960 -> 633105
  PTR: 140262719322752
    no heap ptr of value: 0 or 0
  PTR: 140262719322744
    OBJ PTR: 632977
    OBJ PTR: 632976 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632976 -> 633121
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 34969 or 69938
  PTR: 140262719322720
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322712
    OBJ PTR: 632993
    OBJ PTR: 632992 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632992 -> 633137
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 0 or 0
  PTR: 140262719322688
    no heap ptr of value: 0 or 0
  PTR: 140262719322680
    no heap ptr of value: 0 or 0
  PTR: 140262719322672
    no heap ptr of value: 0 or 0
  PTR: 140262719322664
    no heap ptr of value: 0 or 0
  PTR: 140262719322656
    no heap ptr of value: 0 or 0
  PTR: 140262719322648
    no heap ptr of value: 0 or 0
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 0 or 0
  PTR: 140262719322624
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 633072
  free_ptr: 633152
  PTR: 633072
    no heap ptr of value: 1 or 2
  PTR: 633080
    no heap ptr of value: 10 or 20
  PTR: 633088
    no heap ptr of value: 1 or 2
  PTR: 633096
    no heap ptr of value: 0 or 0
  PTR: 633104
    no heap ptr of value: 1 or 2
  PTR: 633112
    no heap ptr of value: 37632 or 75264
  PTR: 633120
    no heap ptr of value: 1 or 2
  PTR: 633128
    no heap ptr of value: 0 or 0
  PTR: 633136
    no heap ptr of value: 1 or 2
  PTR: 633144
    no heap ptr of value: 33536 or 67072
Resulting heap:
  PTR: 633072 --> 2
  PTR: 633080 --> 20
  PTR: 633088 --> 2
  PTR: 633096 --> 0
  PTR: 633104 --> 2
  PTR: 633112 --> 75264
  PTR: 633120 --> 2
  PTR: 633128 --> 0
  PTR: 633136 --> 2
  PTR: 633144 --> 67072
––––––––––––––––––––––––––––––––
RT_CAPTURE END 633152 130
RT_CAPTURE START 140262719322624
sp: 140262719322624  fp: 140262719322736

–––––––––– gc_collect ––––––––––
from begin: 633072
from end:   634096
to begin:   634112
to end:     635136
free_ptr:   633712
Starting heap:
  PTR: 633072 --> 2
  PTR: 633080 --> 20
  PTR: 633088 --> 2
  PTR: 633096 --> 0
  PTR: 633104 --> 2
  PTR: 633112 --> 75264
  PTR: 633120 --> 2
  PTR: 633128 --> 0
  PTR: 633136 --> 2
  PTR: 633144 --> 67072
  PTR: 633152 --> 130
  PTR: 633160 --> 140262719322624
  PTR: 633168 --> 140262719322736
  PTR: 633176 --> 0
  PTR: 633184 --> 50
  PTR: 633192 --> 0
  PTR: 633200 --> 0
  PTR: 633208 --> 0
  PTR: 633216 --> 0
  PTR: 633224 --> 0
  PTR: 633232 --> 0
  PTR: 633240 --> 0
  PTR: 633248 --> 0
  PTR: 633256 --> 0
  PTR: 633264 --> 0
  PTR: 633272 --> 0
  PTR: 633280 --> 633137
  PTR: 633288 --> 140262719322816
  PTR: 633296 --> 69938
  PTR: 633304 --> 0
  PTR: 633312 --> 633121
  PTR: 633320 --> 0
  PTR: 633328 --> 633105
  PTR: 633336 --> 67072
  PTR: 633344 --> 633089
  PTR: 633352 --> 633073
  PTR: 633360 --> 75264
  PTR: 633368 --> 140262719322928
  PTR: 633376 --> 74968
  PTR: 633384 --> 69376
  PTR: 633392 --> 0
  PTR: 633400 --> 0
  PTR: 633408 --> 0
  PTR: 633416 --> 0
  PTR: 633424 --> 0
  PTR: 633432 --> 0
  PTR: 633440 --> 0
  PTR: 633448 --> 0
  PTR: 633456 --> 0
  PTR: 633464 --> 0
  PTR: 633472 --> 0
  PTR: 633480 --> 0
  PTR: 633488 --> 0
  PTR: 633496 --> 0
  PTR: 633504 --> 0
  PTR: 633512 --> 0
  PTR: 633520 --> 0
  PTR: 633528 --> 0
  PTR: 633536 --> 0
  PTR: 633544 --> 0
  PTR: 633552 --> 0
  PTR: 633560 --> 0
  PTR: 633568 --> 0
  PTR: 633576 --> 0
  PTR: 633584 --> 0
  PTR: 633592 --> 0
  PTR: 633600 --> 0
  PTR: 633608 --> 0
  PTR: 633616 --> 0
  PTR: 633624 --> 0
  PTR: 633632 --> 0
  PTR: 633640 --> 0
  PTR: 633648 --> 0
  PTR: 633656 --> 0
  PTR: 633664 --> 0
  PTR: 633672 --> 0
  PTR: 633680 --> 2
  PTR: 633688 --> 75264
  PTR: 633696 --> 2
  PTR: 633704 --> 67072
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 633153
    OBJ PTR: 633152 -> 130
    heap ptr: copying object of 66 words...
    heap ptr: object 633152 -> 634113
  PTR: 140262719322784
    OBJ PTR: 633073
    OBJ PTR: 633072 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633072 -> 634641
  PTR: 140262719322776
    OBJ PTR: 633089
    OBJ PTR: 633088 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633088 -> 634657
  PTR: 140262719322768
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322760
    OBJ PTR: 633681
    OBJ PTR: 633680 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633680 -> 634673
  PTR: 140262719322752
    no heap ptr of value: 33536 or 67072
  PTR: 140262719322744
    OBJ PTR: 633121
    OBJ PTR: 633120 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633120 -> 634689
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 35086 or 70172
  PTR: 140262719322720
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322712
    OBJ PTR: 633697
    OBJ PTR: 633696 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633696 -> 634705
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 0 or 0
  PTR: 140262719322688
    no heap ptr of value: 0 or 0
  PTR: 140262719322680
    no heap ptr of value: 0 or 0
  PTR: 140262719322672
    no heap ptr of value: 0 or 0
  PTR: 140262719322664
    no heap ptr of value: 0 or 0
  PTR: 140262719322656
    no heap ptr of value: 0 or 0
  PTR: 140262719322648
    no heap ptr of value: 0 or 0
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 0 or 0
  PTR: 140262719322624
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 634112
  free_ptr: 634720
  PTR: 634112
    no heap ptr of value: 65 or 130
  PTR: 634120
    no heap ptr of value: 70131359661312 or 140262719322624
  PTR: 634128
    no heap ptr of value: 70131359661368 or 140262719322736
  PTR: 634136
    no heap ptr of value: 0 or 0
  PTR: 634144
    no heap ptr of value: 25 or 50
  PTR: 634152
    no heap ptr of value: 0 or 0
  PTR: 634160
    no heap ptr of value: 0 or 0
  PTR: 634168
    no heap ptr of value: 0 or 0
  PTR: 634176
    no heap ptr of value: 0 or 0
  PTR: 634184
    no heap ptr of value: 0 or 0
  PTR: 634192
    no heap ptr of value: 0 or 0
  PTR: 634200
    no heap ptr of value: 0 or 0
  PTR: 634208
    no heap ptr of value: 0 or 0
  PTR: 634216
    no heap ptr of value: 0 or 0
  PTR: 634224
    no heap ptr of value: 0 or 0
  PTR: 634232
    no heap ptr of value: 0 or 0
  PTR: 634240
    OBJ PTR: 633137
    OBJ PTR: 633136 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633136 -> 634721
  PTR: 634248
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 634256
    no heap ptr of value: 34969 or 69938
  PTR: 634264
    no heap ptr of value: 0 or 0
  PTR: 634272
    OBJ PTR: 633121
    OBJ PTR: 633120 -> 634689
    heap ptr: object already copied
    copied to: 634272; md: 634689
  PTR: 634280
    no heap ptr of value: 0 or 0
  PTR: 634288
    OBJ PTR: 633105
    OBJ PTR: 633104 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633104 -> 634737
  PTR: 634296
    no heap ptr of value: 33536 or 67072
  PTR: 634304
    OBJ PTR: 633089
    OBJ PTR: 633088 -> 634657
    heap ptr: object already copied
    copied to: 634304; md: 634657
  PTR: 634312
    OBJ PTR: 633073
    OBJ PTR: 633072 -> 634641
    heap ptr: object already copied
    copied to: 634312; md: 634641
  PTR: 634320
    no heap ptr of value: 37632 or 75264
  PTR: 634328
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 634336
    no heap ptr of value: 37484 or 74968
  PTR: 634344
    no heap ptr of value: 34688 or 69376
  PTR: 634352
    no heap ptr of value: 0 or 0
  PTR: 634360
    no heap ptr of value: 0 or 0
  PTR: 634368
    no heap ptr of value: 0 or 0
  PTR: 634376
    no heap ptr of value: 0 or 0
  PTR: 634384
    no heap ptr of value: 0 or 0
  PTR: 634392
    no heap ptr of value: 0 or 0
  PTR: 634400
    no heap ptr of value: 0 or 0
  PTR: 634408
    no heap ptr of value: 0 or 0
  PTR: 634416
    no heap ptr of value: 0 or 0
  PTR: 634424
    no heap ptr of value: 0 or 0
  PTR: 634432
    no heap ptr of value: 0 or 0
  PTR: 634440
    no heap ptr of value: 0 or 0
  PTR: 634448
    no heap ptr of value: 0 or 0
  PTR: 634456
    no heap ptr of value: 0 or 0
  PTR: 634464
    no heap ptr of value: 0 or 0
  PTR: 634472
    no heap ptr of value: 0 or 0
  PTR: 634480
    no heap ptr of value: 0 or 0
  PTR: 634488
    no heap ptr of value: 0 or 0
  PTR: 634496
    no heap ptr of value: 0 or 0
  PTR: 634504
    no heap ptr of value: 0 or 0
  PTR: 634512
    no heap ptr of value: 0 or 0
  PTR: 634520
    no heap ptr of value: 0 or 0
  PTR: 634528
    no heap ptr of value: 0 or 0
  PTR: 634536
    no heap ptr of value: 0 or 0
  PTR: 634544
    no heap ptr of value: 0 or 0
  PTR: 634552
    no heap ptr of value: 0 or 0
  PTR: 634560
    no heap ptr of value: 0 or 0
  PTR: 634568
    no heap ptr of value: 0 or 0
  PTR: 634576
    no heap ptr of value: 0 or 0
  PTR: 634584
    no heap ptr of value: 0 or 0
  PTR: 634592
    no heap ptr of value: 0 or 0
  PTR: 634600
    no heap ptr of value: 0 or 0
  PTR: 634608
    no heap ptr of value: 0 or 0
  PTR: 634616
    no heap ptr of value: 0 or 0
  PTR: 634624
    no heap ptr of value: 0 or 0
  PTR: 634632
    no heap ptr of value: 0 or 0
  PTR: 634640
    no heap ptr of value: 1 or 2
  PTR: 634648
    no heap ptr of value: 10 or 20
  PTR: 634656
    no heap ptr of value: 1 or 2
  PTR: 634664
    no heap ptr of value: 0 or 0
  PTR: 634672
    no heap ptr of value: 1 or 2
  PTR: 634680
    no heap ptr of value: 37632 or 75264
  PTR: 634688
    no heap ptr of value: 1 or 2
  PTR: 634696
    no heap ptr of value: 0 or 0
  PTR: 634704
    no heap ptr of value: 1 or 2
  PTR: 634712
    no heap ptr of value: 33536 or 67072
  PTR: 634720
    no heap ptr of value: 1 or 2
  PTR: 634728
    no heap ptr of value: 33536 or 67072
  PTR: 634736
    no heap ptr of value: 1 or 2
  PTR: 634744
    no heap ptr of value: 37632 or 75264
Resulting heap:
  PTR: 634112 --> 130
  PTR: 634120 --> 140262719322624
  PTR: 634128 --> 140262719322736
  PTR: 634136 --> 0
  PTR: 634144 --> 50
  PTR: 634152 --> 0
  PTR: 634160 --> 0
  PTR: 634168 --> 0
  PTR: 634176 --> 0
  PTR: 634184 --> 0
  PTR: 634192 --> 0
  PTR: 634200 --> 0
  PTR: 634208 --> 0
  PTR: 634216 --> 0
  PTR: 634224 --> 0
  PTR: 634232 --> 0
  PTR: 634240 --> 634721
  PTR: 634248 --> 140262719322816
  PTR: 634256 --> 69938
  PTR: 634264 --> 0
  PTR: 634272 --> 634689
  PTR: 634280 --> 0
  PTR: 634288 --> 634737
  PTR: 634296 --> 67072
  PTR: 634304 --> 634657
  PTR: 634312 --> 634641
  PTR: 634320 --> 75264
  PTR: 634328 --> 140262719322928
  PTR: 634336 --> 74968
  PTR: 634344 --> 69376
  PTR: 634352 --> 0
  PTR: 634360 --> 0
  PTR: 634368 --> 0
  PTR: 634376 --> 0
  PTR: 634384 --> 0
  PTR: 634392 --> 0
  PTR: 634400 --> 0
  PTR: 634408 --> 0
  PTR: 634416 --> 0
  PTR: 634424 --> 0
  PTR: 634432 --> 0
  PTR: 634440 --> 0
  PTR: 634448 --> 0
  PTR: 634456 --> 0
  PTR: 634464 --> 0
  PTR: 634472 --> 0
  PTR: 634480 --> 0
  PTR: 634488 --> 0
  PTR: 634496 --> 0
  PTR: 634504 --> 0
  PTR: 634512 --> 0
  PTR: 634520 --> 0
  PTR: 634528 --> 0
  PTR: 634536 --> 0
  PTR: 634544 --> 0
  PTR: 634552 --> 0
  PTR: 634560 --> 0
  PTR: 634568 --> 0
  PTR: 634576 --> 0
  PTR: 634584 --> 0
  PTR: 634592 --> 0
  PTR: 634600 --> 0
  PTR: 634608 --> 0
  PTR: 634616 --> 0
  PTR: 634624 --> 0
  PTR: 634632 --> 0
  PTR: 634640 --> 2
  PTR: 634648 --> 20
  PTR: 634656 --> 2
  PTR: 634664 --> 0
  PTR: 634672 --> 2
  PTR: 634680 --> 75264
  PTR: 634688 --> 2
  PTR: 634696 --> 0
  PTR: 634704 --> 2
  PTR: 634712 --> 67072
  PTR: 634720 --> 2
  PTR: 634728 --> 67072
  PTR: 634736 --> 2
  PTR: 634744 --> 75264
Reallocating spaces:
  requested words:      66
  current space words:  128
  new space words:      256
  to_space begin:       633072
  to_space end:         634096
  from_space begin:     634112
  from_space end:       635136
  free_ptr:             634752
from begin: 634112
from end:   635136
to begin:   635152
to end:     637200
free_ptr:   634752
Starting heap:
  PTR: 634112 --> 130
  PTR: 634120 --> 140262719322624
  PTR: 634128 --> 140262719322736
  PTR: 634136 --> 0
  PTR: 634144 --> 50
  PTR: 634152 --> 0
  PTR: 634160 --> 0
  PTR: 634168 --> 0
  PTR: 634176 --> 0
  PTR: 634184 --> 0
  PTR: 634192 --> 0
  PTR: 634200 --> 0
  PTR: 634208 --> 0
  PTR: 634216 --> 0
  PTR: 634224 --> 0
  PTR: 634232 --> 0
  PTR: 634240 --> 634721
  PTR: 634248 --> 140262719322816
  PTR: 634256 --> 69938
  PTR: 634264 --> 0
  PTR: 634272 --> 634689
  PTR: 634280 --> 0
  PTR: 634288 --> 634737
  PTR: 634296 --> 67072
  PTR: 634304 --> 634657
  PTR: 634312 --> 634641
  PTR: 634320 --> 75264
  PTR: 634328 --> 140262719322928
  PTR: 634336 --> 74968
  PTR: 634344 --> 69376
  PTR: 634352 --> 0
  PTR: 634360 --> 0
  PTR: 634368 --> 0
  PTR: 634376 --> 0
  PTR: 634384 --> 0
  PTR: 634392 --> 0
  PTR: 634400 --> 0
  PTR: 634408 --> 0
  PTR: 634416 --> 0
  PTR: 634424 --> 0
  PTR: 634432 --> 0
  PTR: 634440 --> 0
  PTR: 634448 --> 0
  PTR: 634456 --> 0
  PTR: 634464 --> 0
  PTR: 634472 --> 0
  PTR: 634480 --> 0
  PTR: 634488 --> 0
  PTR: 634496 --> 0
  PTR: 634504 --> 0
  PTR: 634512 --> 0
  PTR: 634520 --> 0
  PTR: 634528 --> 0
  PTR: 634536 --> 0
  PTR: 634544 --> 0
  PTR: 634552 --> 0
  PTR: 634560 --> 0
  PTR: 634568 --> 0
  PTR: 634576 --> 0
  PTR: 634584 --> 0
  PTR: 634592 --> 0
  PTR: 634600 --> 0
  PTR: 634608 --> 0
  PTR: 634616 --> 0
  PTR: 634624 --> 0
  PTR: 634632 --> 0
  PTR: 634640 --> 2
  PTR: 634648 --> 20
  PTR: 634656 --> 2
  PTR: 634664 --> 0
  PTR: 634672 --> 2
  PTR: 634680 --> 75264
  PTR: 634688 --> 2
  PTR: 634696 --> 0
  PTR: 634704 --> 2
  PTR: 634712 --> 67072
  PTR: 634720 --> 2
  PTR: 634728 --> 67072
  PTR: 634736 --> 2
  PTR: 634744 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37484 or 74968
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 634113
    OBJ PTR: 634112 -> 130
    heap ptr: copying object of 66 words...
    heap ptr: object 634112 -> 635153
  PTR: 140262719322784
    OBJ PTR: 634641
    OBJ PTR: 634640 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634640 -> 635681
  PTR: 140262719322776
    OBJ PTR: 634657
    OBJ PTR: 634656 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634656 -> 635697
  PTR: 140262719322768
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322760
    OBJ PTR: 634673
    OBJ PTR: 634672 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634672 -> 635713
  PTR: 140262719322752
    no heap ptr of value: 33536 or 67072
  PTR: 140262719322744
    OBJ PTR: 634689
    OBJ PTR: 634688 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634688 -> 635729
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 35086 or 70172
  PTR: 140262719322720
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322712
    OBJ PTR: 634705
    OBJ PTR: 634704 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634704 -> 635745
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 0 or 0
  PTR: 140262719322688
    no heap ptr of value: 0 or 0
  PTR: 140262719322680
    no heap ptr of value: 0 or 0
  PTR: 140262719322672
    no heap ptr of value: 0 or 0
  PTR: 140262719322664
    no heap ptr of value: 0 or 0
  PTR: 140262719322656
    no heap ptr of value: 0 or 0
  PTR: 140262719322648
    no heap ptr of value: 0 or 0
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 0 or 0
  PTR: 140262719322624
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635760
  PTR: 635152
    no heap ptr of value: 65 or 130
  PTR: 635160
    no heap ptr of value: 70131359661312 or 140262719322624
  PTR: 635168
    no heap ptr of value: 70131359661368 or 140262719322736
  PTR: 635176
    no heap ptr of value: 0 or 0
  PTR: 635184
    no heap ptr of value: 25 or 50
  PTR: 635192
    no heap ptr of value: 0 or 0
  PTR: 635200
    no heap ptr of value: 0 or 0
  PTR: 635208
    no heap ptr of value: 0 or 0
  PTR: 635216
    no heap ptr of value: 0 or 0
  PTR: 635224
    no heap ptr of value: 0 or 0
  PTR: 635232
    no heap ptr of value: 0 or 0
  PTR: 635240
    no heap ptr of value: 0 or 0
  PTR: 635248
    no heap ptr of value: 0 or 0
  PTR: 635256
    no heap ptr of value: 0 or 0
  PTR: 635264
    no heap ptr of value: 0 or 0
  PTR: 635272
    no heap ptr of value: 0 or 0
  PTR: 635280
    OBJ PTR: 634721
    OBJ PTR: 634720 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634720 -> 635761
  PTR: 635288
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635296
    no heap ptr of value: 34969 or 69938
  PTR: 635304
    no heap ptr of value: 0 or 0
  PTR: 635312
    OBJ PTR: 634689
    OBJ PTR: 634688 -> 635729
    heap ptr: object already copied
    copied to: 635312; md: 635729
  PTR: 635320
    no heap ptr of value: 0 or 0
  PTR: 635328
    OBJ PTR: 634737
    OBJ PTR: 634736 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634736 -> 635777
  PTR: 635336
    no heap ptr of value: 33536 or 67072
  PTR: 635344
    OBJ PTR: 634657
    OBJ PTR: 634656 -> 635697
    heap ptr: object already copied
    copied to: 635344; md: 635697
  PTR: 635352
    OBJ PTR: 634641
    OBJ PTR: 634640 -> 635681
    heap ptr: object already copied
    copied to: 635352; md: 635681
  PTR: 635360
    no heap ptr of value: 37632 or 75264
  PTR: 635368
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635376
    no heap ptr of value: 37484 or 74968
  PTR: 635384
    no heap ptr of value: 34688 or 69376
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    no heap ptr of value: 0 or 0
  PTR: 635424
    no heap ptr of value: 0 or 0
  PTR: 635432
    no heap ptr of value: 0 or 0
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    no heap ptr of value: 0 or 0
  PTR: 635456
    no heap ptr of value: 0 or 0
  PTR: 635464
    no heap ptr of value: 0 or 0
  PTR: 635472
    no heap ptr of value: 0 or 0
  PTR: 635480
    no heap ptr of value: 0 or 0
  PTR: 635488
    no heap ptr of value: 0 or 0
  PTR: 635496
    no heap ptr of value: 0 or 0
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    no heap ptr of value: 0 or 0
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    no heap ptr of value: 0 or 0
  PTR: 635600
    no heap ptr of value: 0 or 0
  PTR: 635608
    no heap ptr of value: 0 or 0
  PTR: 635616
    no heap ptr of value: 0 or 0
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 1 or 2
  PTR: 635688
    no heap ptr of value: 10 or 20
  PTR: 635696
    no heap ptr of value: 1 or 2
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 1 or 2
  PTR: 635720
    no heap ptr of value: 37632 or 75264
  PTR: 635728
    no heap ptr of value: 1 or 2
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 1 or 2
  PTR: 635752
    no heap ptr of value: 33536 or 67072
  PTR: 635760
    no heap ptr of value: 1 or 2
  PTR: 635768
    no heap ptr of value: 33536 or 67072
  PTR: 635776
    no heap ptr of value: 1 or 2
  PTR: 635784
    no heap ptr of value: 37632 or 75264
Resulting heap:
  PTR: 635152 --> 130
  PTR: 635160 --> 140262719322624
  PTR: 635168 --> 140262719322736
  PTR: 635176 --> 0
  PTR: 635184 --> 50
  PTR: 635192 --> 0
  PTR: 635200 --> 0
  PTR: 635208 --> 0
  PTR: 635216 --> 0
  PTR: 635224 --> 0
  PTR: 635232 --> 0
  PTR: 635240 --> 0
  PTR: 635248 --> 0
  PTR: 635256 --> 0
  PTR: 635264 --> 0
  PTR: 635272 --> 0
  PTR: 635280 --> 635761
  PTR: 635288 --> 140262719322816
  PTR: 635296 --> 69938
  PTR: 635304 --> 0
  PTR: 635312 --> 635729
  PTR: 635320 --> 0
  PTR: 635328 --> 635777
  PTR: 635336 --> 67072
  PTR: 635344 --> 635697
  PTR: 635352 --> 635681
  PTR: 635360 --> 75264
  PTR: 635368 --> 140262719322928
  PTR: 635376 --> 74968
  PTR: 635384 --> 69376
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 0
  PTR: 635424 --> 0
  PTR: 635432 --> 0
  PTR: 635440 --> 0
  PTR: 635448 --> 0
  PTR: 635456 --> 0
  PTR: 635464 --> 0
  PTR: 635472 --> 0
  PTR: 635480 --> 0
  PTR: 635488 --> 0
  PTR: 635496 --> 0
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 0
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 0
  PTR: 635600 --> 0
  PTR: 635608 --> 0
  PTR: 635616 --> 0
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 2
  PTR: 635688 --> 20
  PTR: 635696 --> 2
  PTR: 635704 --> 0
  PTR: 635712 --> 2
  PTR: 635720 --> 75264
  PTR: 635728 --> 2
  PTR: 635736 --> 0
  PTR: 635744 --> 2
  PTR: 635752 --> 67072
  PTR: 635760 --> 2
  PTR: 635768 --> 67072
  PTR: 635776 --> 2
  PTR: 635784 --> 75264
––––––––––––––––––––––––––––––––
RT_CAPTURE END 635792 130
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816
RT_CAPTURE END 636424 110
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 130
  PTR: 635160 --> 140262719322624
  PTR: 635168 --> 140262719322736
  PTR: 635176 --> 0
  PTR: 635184 --> 50
  PTR: 635192 --> 0
  PTR: 635200 --> 0
  PTR: 635208 --> 0
  PTR: 635216 --> 0
  PTR: 635224 --> 0
  PTR: 635232 --> 0
  PTR: 635240 --> 0
  PTR: 635248 --> 0
  PTR: 635256 --> 0
  PTR: 635264 --> 0
  PTR: 635272 --> 0
  PTR: 635280 --> 635761
  PTR: 635288 --> 140262719322816
  PTR: 635296 --> 69938
  PTR: 635304 --> 0
  PTR: 635312 --> 635729
  PTR: 635320 --> 0
  PTR: 635328 --> 635777
  PTR: 635336 --> 67072
  PTR: 635344 --> 635697
  PTR: 635352 --> 635681
  PTR: 635360 --> 75264
  PTR: 635368 --> 140262719322928
  PTR: 635376 --> 74968
  PTR: 635384 --> 69376
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 0
  PTR: 635424 --> 0
  PTR: 635432 --> 0
  PTR: 635440 --> 0
  PTR: 635448 --> 0
  PTR: 635456 --> 0
  PTR: 635464 --> 0
  PTR: 635472 --> 0
  PTR: 635480 --> 0
  PTR: 635488 --> 0
  PTR: 635496 --> 0
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 0
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 0
  PTR: 635600 --> 0
  PTR: 635608 --> 0
  PTR: 635616 --> 0
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 2
  PTR: 635688 --> 20
  PTR: 635696 --> 2
  PTR: 635704 --> 636321
  PTR: 635712 --> 2
  PTR: 635720 --> 75264
  PTR: 635728 --> 2
  PTR: 635736 --> 636353
  PTR: 635744 --> 2
  PTR: 635752 --> 67072
  PTR: 635760 --> 2
  PTR: 635768 --> 67072
  PTR: 635776 --> 2
  PTR: 635784 --> 75264
  PTR: 635792 --> 130
  PTR: 635800 --> 140262719322624
  PTR: 635808 --> 140262719322736
  PTR: 635816 --> 0
  PTR: 635824 --> 50
  PTR: 635832 --> 0
  PTR: 635840 --> 0
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 0
  PTR: 635920 --> 635745
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 70172
  PTR: 635944 --> 0
  PTR: 635952 --> 635729
  PTR: 635960 --> 67072
  PTR: 635968 --> 635713
  PTR: 635976 --> 75264
  PTR: 635984 --> 635697
  PTR: 635992 --> 635681
  PTR: 636000 --> 635153
  PTR: 636008 --> 140262719322928
  PTR: 636016 --> 74968
  PTR: 636024 --> 69376
  PTR: 636032 --> 0
  PTR: 636040 --> 0
  PTR: 636048 --> 0
  PTR: 636056 --> 0
  PTR: 636064 --> 0
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 6
  PTR: 636328 --> 635153
  PTR: 636336 --> 636425
  PTR: 636344 --> 2
  PTR: 636352 --> 6
  PTR: 636360 --> 68864
  PTR: 636368 --> 635697
  PTR: 636376 --> 635681
  PTR: 636384 --> 4
  PTR: 636392 --> 69120
  PTR: 636400 --> 635729
  PTR: 636408 --> 2
  PTR: 636416 --> 75264
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 636385
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 0
  PTR: 636544 --> 0
  PTR: 636552 --> 636353
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 636321
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636889
  PTR: 636944 --> 636905
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 636353
    OBJ PTR: 636352 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636352 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 636385
    OBJ PTR: 636384 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 636384 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636905
    OBJ PTR: 636904 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636904 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636889
    OBJ PTR: 636888 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636888 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 636385
    OBJ PTR: 636384 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635697
    OBJ PTR: 635696 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635696 -> 637337
  PTR: 637240
    OBJ PTR: 635681
    OBJ PTR: 635680 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635680 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635729
    OBJ PTR: 635728 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635728 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636889
    OBJ PTR: 636888 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636905
    OBJ PTR: 636904 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 0 or 0
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 636321
    OBJ PTR: 636320 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636320 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 636321
    OBJ PTR: 636320 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 636353
    OBJ PTR: 636352 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 130
    heap ptr: copying object of 66 words...
    heap ptr: object 635152 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 637945
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 65 or 130
  PTR: 637424
    no heap ptr of value: 70131359661312 or 140262719322624
  PTR: 637432
    no heap ptr of value: 70131359661368 or 140262719322736
  PTR: 637440
    no heap ptr of value: 0 or 0
  PTR: 637448
    no heap ptr of value: 25 or 50
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    no heap ptr of value: 0 or 0
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 635761
    OBJ PTR: 635760 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635760 -> 638393
  PTR: 637552
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637560
    no heap ptr of value: 34969 or 69938
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 635729
    OBJ PTR: 635728 -> 637369
    heap ptr: object already copied
    copied to: 637576; md: 637369
  PTR: 637584
    no heap ptr of value: 0 or 0
  PTR: 637592
    OBJ PTR: 635777
    OBJ PTR: 635776 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635776 -> 638409
  PTR: 637600
    no heap ptr of value: 33536 or 67072
  PTR: 637608
    OBJ PTR: 635697
    OBJ PTR: 635696 -> 637337
    heap ptr: object already copied
    copied to: 637608; md: 637337
  PTR: 637616
    OBJ PTR: 635681
    OBJ PTR: 635680 -> 637353
    heap ptr: object already copied
    copied to: 637616; md: 637353
  PTR: 637624
    no heap ptr of value: 37632 or 75264
  PTR: 637632
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637640
    no heap ptr of value: 37484 or 74968
  PTR: 637648
    no heap ptr of value: 34688 or 69376
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    no heap ptr of value: 0 or 0
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    no heap ptr of value: 0 or 0
  PTR: 637728
    no heap ptr of value: 0 or 0
  PTR: 637736
    no heap ptr of value: 0 or 0
  PTR: 637744
    no heap ptr of value: 0 or 0
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 55 or 110
  PTR: 637952
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637960
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637968
    no heap ptr of value: 0 or 0
  PTR: 637976
    no heap ptr of value: 15 or 30
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    OBJ PTR: 636385
    OBJ PTR: 636384 -> 637249
    heap ptr: object already copied
    copied to: 638032; md: 637249
  PTR: 638040
    no heap ptr of value: 0 or 0
  PTR: 638048
    no heap ptr of value: 0 or 0
  PTR: 638056
    no heap ptr of value: 0 or 0
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    OBJ PTR: 636353
    OBJ PTR: 636352 -> 637217
    heap ptr: object already copied
    copied to: 638072; md: 637217
  PTR: 638080
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638088
    no heap ptr of value: 37495 or 74990
  PTR: 638096
    no heap ptr of value: 34688 or 69376
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    no heap ptr of value: 0 or 0
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 0 or 0
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    no heap ptr of value: 0 or 0
  PTR: 638176
    no heap ptr of value: 0 or 0
  PTR: 638184
    no heap ptr of value: 0 or 0
  PTR: 638192
    no heap ptr of value: 0 or 0
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 1 or 2
  PTR: 638400
    no heap ptr of value: 33536 or 67072
  PTR: 638408
    no heap ptr of value: 1 or 2
  PTR: 638416
    no heap ptr of value: 37632 or 75264
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 0
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 637945
  PTR: 637408 --> 2
  PTR: 637416 --> 130
  PTR: 637424 --> 140262719322624
  PTR: 637432 --> 140262719322736
  PTR: 637440 --> 0
  PTR: 637448 --> 50
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 0
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638393
  PTR: 637552 --> 140262719322816
  PTR: 637560 --> 69938
  PTR: 637568 --> 0
  PTR: 637576 --> 637369
  PTR: 637584 --> 0
  PTR: 637592 --> 638409
  PTR: 637600 --> 67072
  PTR: 637608 --> 637337
  PTR: 637616 --> 637353
  PTR: 637624 --> 75264
  PTR: 637632 --> 140262719322928
  PTR: 637640 --> 74968
  PTR: 637648 --> 69376
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 0
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 0
  PTR: 637728 --> 0
  PTR: 637736 --> 0
  PTR: 637744 --> 0
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 110
  PTR: 637952 --> 140262719322704
  PTR: 637960 --> 140262719322816
  PTR: 637968 --> 0
  PTR: 637976 --> 30
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 637249
  PTR: 638040 --> 0
  PTR: 638048 --> 0
  PTR: 638056 --> 0
  PTR: 638064 --> 0
  PTR: 638072 --> 637217
  PTR: 638080 --> 140262719322928
  PTR: 638088 --> 74990
  PTR: 638096 --> 69376
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 0
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 0
  PTR: 638160 --> 0
  PTR: 638168 --> 0
  PTR: 638176 --> 0
  PTR: 638184 --> 0
  PTR: 638192 --> 0
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 2
  PTR: 638400 --> 67072
  PTR: 638408 --> 2
  PTR: 638416 --> 75264
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638424 154
RT_INVOKE START 637944 0
RT_INVOKE END 637944
0
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639080
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 0
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638425
  PTR: 637400 --> 637945
  PTR: 637408 --> 2
  PTR: 637416 --> 130
  PTR: 637424 --> 140262719322624
  PTR: 637432 --> 140262719322736
  PTR: 637440 --> 0
  PTR: 637448 --> 50
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 0
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638393
  PTR: 637552 --> 140262719322816
  PTR: 637560 --> 69938
  PTR: 637568 --> 0
  PTR: 637576 --> 637369
  PTR: 637584 --> 0
  PTR: 637592 --> 638409
  PTR: 637600 --> 67072
  PTR: 637608 --> 637337
  PTR: 637616 --> 637353
  PTR: 637624 --> 75264
  PTR: 637632 --> 140262719322928
  PTR: 637640 --> 74968
  PTR: 637648 --> 69376
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 0
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 0
  PTR: 637728 --> 0
  PTR: 637736 --> 0
  PTR: 637744 --> 0
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 110
  PTR: 637952 --> 140262719322704
  PTR: 637960 --> 140262719322816
  PTR: 637968 --> 0
  PTR: 637976 --> 30
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 637249
  PTR: 638040 --> 0
  PTR: 638048 --> 0
  PTR: 638056 --> 0
  PTR: 638064 --> 0
  PTR: 638072 --> 637217
  PTR: 638080 --> 140262719322928
  PTR: 638088 --> 74990
  PTR: 638096 --> 69376
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 0
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 0
  PTR: 638160 --> 0
  PTR: 638168 --> 0
  PTR: 638176 --> 0
  PTR: 638184 --> 0
  PTR: 638192 --> 0
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 2
  PTR: 638400 --> 67072
  PTR: 638408 --> 2
  PTR: 638416 --> 75264
  PTR: 638424 --> 154
  PTR: 638432 --> 140262719322528
  PTR: 638440 --> 140262719322640
  PTR: 638448 --> 0
  PTR: 638456 --> 74
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 0
  PTR: 638496 --> 0
  PTR: 638504 --> 0
  PTR: 638512 --> 637249
  PTR: 638520 --> 0
  PTR: 638528 --> 0
  PTR: 638536 --> 0
  PTR: 638544 --> 0
  PTR: 638552 --> 637273
  PTR: 638560 --> 140262719322704
  PTR: 638568 --> 68230
  PTR: 638576 --> 0
  PTR: 638584 --> 637321
  PTR: 638592 --> 637305
  PTR: 638600 --> 20
  PTR: 638608 --> 75264
  PTR: 638616 --> 637273
  PTR: 638624 --> 140262719322816
  PTR: 638632 --> 75346
  PTR: 638640 --> 0
  PTR: 638648 --> 0
  PTR: 638656 --> 0
  PTR: 638664 --> 0
  PTR: 638672 --> 0
  PTR: 638680 --> 0
  PTR: 638688 --> 637249
  PTR: 638696 --> 0
  PTR: 638704 --> 0
  PTR: 638712 --> 0
  PTR: 638720 --> 0
  PTR: 638728 --> 637217
  PTR: 638736 --> 140262719322928
  PTR: 638744 --> 74990
  PTR: 638752 --> 69376
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 0
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 0
  PTR: 638832 --> 0
  PTR: 638840 --> 0
  PTR: 638848 --> 0
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 1 or 2
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638425
    OBJ PTR: 638424 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638424 -> 635289
  PTR: 635272
    OBJ PTR: 637945
    OBJ PTR: 637944 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 637944 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 0 or 0
  PTR: 635824
    no heap ptr of value: 0 or 0
  PTR: 635832
    no heap ptr of value: 0 or 0
  PTR: 635840
    no heap ptr of value: 0 or 0
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 0 or 0
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 0 or 0
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 0 or 0
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 0
  PTR: 635824 --> 0
  PTR: 635832 --> 0
  PTR: 635840 --> 0
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 0
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 0
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 0
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 0
  PTR: 635824 --> 0
  PTR: 635832 --> 0
  PTR: 635840 --> 0
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 0
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 0
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 2
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 2
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 1 or 2
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 0 or 0
  PTR: 637952
    no heap ptr of value: 0 or 0
  PTR: 637960
    no heap ptr of value: 0 or 0
  PTR: 637968
    no heap ptr of value: 0 or 0
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 1 or 2
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 2
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 0
  PTR: 637952 --> 0
  PTR: 637960 --> 0
  PTR: 637968 --> 0
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 2
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 2
RT_INVOKE END 638040
1
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 2
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 0
  PTR: 637952 --> 0
  PTR: 637960 --> 0
  PTR: 637968 --> 0
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 2
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 2
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 2 or 4
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 1 or 2
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 1 or 2
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 1 or 2
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 2
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 2
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 2
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 2
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 2
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 4
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 4
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 2 or 4
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 2 or 4
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 4
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 4
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 4
RT_INVOKE END 638040
2
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 4
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 4
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 4
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 3 or 6
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 2 or 4
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 2 or 4
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 2 or 4
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 4
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 4
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 4
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 4
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 4
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 6
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 6
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 3 or 6
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 3 or 6
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 6
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 6
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 6
RT_INVOKE END 638040
3
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 6
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 6
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 6
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 4 or 8
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 3 or 6
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 3 or 6
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 3 or 6
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 6
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 6
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 6
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 6
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 6
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 8
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 8
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 4 or 8
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 4 or 8
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 8
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 8
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 8
RT_INVOKE END 638040
4
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 8
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 8
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 8
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 5 or 10
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 4 or 8
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 4 or 8
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 4 or 8
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 8
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 8
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 8
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 8
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 8
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 10
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 10
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 5 or 10
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 5 or 10
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 10
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 10
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 10
RT_INVOKE END 638040
5
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 10
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 10
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 10
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 6 or 12
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 5 or 10
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 5 or 10
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 5 or 10
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 10
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 10
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 10
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 10
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 10
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 12
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 12
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 6 or 12
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 6 or 12
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 12
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 12
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 12
RT_INVOKE END 638040
6
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 12
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 12
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 12
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 7 or 14
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 6 or 12
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 6 or 12
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 6 or 12
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 12
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 12
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 12
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 12
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 12
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 14
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 14
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 7 or 14
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 7 or 14
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 14
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 14
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 14
RT_INVOKE END 638040
7
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 14
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 14
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 14
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 8 or 16
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 7 or 14
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 7 or 14
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 7 or 14
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 14
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 14
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 14
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 14
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 14
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 16
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 16
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 74990
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 8 or 16
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 8 or 16
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37495 or 74990
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 16
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 16
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 16
RT_INVOKE END 638040
8
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 16
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 16
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 16
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 74990
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37506 or 75012
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 9 or 18
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 8 or 16
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 8 or 16
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37495 or 74990
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 8 or 16
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 16
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 16
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 16
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_CAPTURE START 140262719322528
sp: 140262719322528  fp: 140262719322640

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636968
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 16
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 16
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 74990
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 18
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 0
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 18
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 75012
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 6
  PTR: 636928 --> 67328
  PTR: 636936 --> 636393
  PTR: 636944 --> 636409
  PTR: 636952 --> 2
  PTR: 636960 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37495 or 74990
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 0 or 0
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
  PTR: 140262719322696
    no heap ptr of value: 37673 or 75346
  PTR: 140262719322688
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 140262719322680
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636920 -> 637273
  PTR: 140262719322672
    no heap ptr of value: 37632 or 75264
  PTR: 140262719322664
    no heap ptr of value: 10 or 20
  PTR: 140262719322656
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 637305
  PTR: 140262719322648
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 637321
  PTR: 140262719322640
    no heap ptr of value: 0 or 0
  PTR: 140262719322632
    no heap ptr of value: 34115 or 68230
  PTR: 140262719322624
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 140262719322616
    OBJ PTR: 636921
    OBJ PTR: 636920 -> 637273
    heap ptr: object already copied
    copied to: 140262719322616; md: 637273
  PTR: 140262719322608
    no heap ptr of value: 0 or 0
  PTR: 140262719322600
    no heap ptr of value: 0 or 0
  PTR: 140262719322592
    no heap ptr of value: 0 or 0
  PTR: 140262719322584
    no heap ptr of value: 0 or 0
  PTR: 140262719322576
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 140262719322576; md: 637249
  PTR: 140262719322568
    no heap ptr of value: 0 or 0
  PTR: 140262719322560
    no heap ptr of value: 0 or 0
  PTR: 140262719322552
    no heap ptr of value: 0 or 0
  PTR: 140262719322544
    no heap ptr of value: 0 or 0
  PTR: 140262719322536
    no heap ptr of value: 0 or 0
  PTR: 140262719322528
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637336
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637337
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637353
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637369
  PTR: 637272
    no heap ptr of value: 3 or 6
  PTR: 637280
    no heap ptr of value: 33664 or 67328
  PTR: 637288
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637288; md: 637321
  PTR: 637296
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637296; md: 637305
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    no heap ptr of value: 9 or 18
  PTR: 637320
    no heap ptr of value: 1 or 2
  PTR: 637328
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637385
  PTR: 637336
    no heap ptr of value: 1 or 2
  PTR: 637344
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637385
    heap ptr: object already copied
    copied to: 637344; md: 637385
  PTR: 637352
    no heap ptr of value: 1 or 2
  PTR: 637360
    no heap ptr of value: 10 or 20
  PTR: 637368
    no heap ptr of value: 1 or 2
  PTR: 637376
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637376; md: 637217
  PTR: 637384
    no heap ptr of value: 3 or 6
  PTR: 637392
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637417
  PTR: 637400
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 638041
  PTR: 637408
    no heap ptr of value: 1 or 2
  PTR: 637416
    no heap ptr of value: 77 or 154
  PTR: 637424
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637432
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637440
    no heap ptr of value: 110 or 220
  PTR: 637448
    no heap ptr of value: 37 or 74
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    no heap ptr of value: 0 or 0
  PTR: 637488
    no heap ptr of value: 0 or 0
  PTR: 637496
    no heap ptr of value: 0 or 0
  PTR: 637504
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637504; md: 637249
  PTR: 637512
    no heap ptr of value: 0 or 0
  PTR: 637520
    no heap ptr of value: 0 or 0
  PTR: 637528
    no heap ptr of value: 0 or 0
  PTR: 637536
    no heap ptr of value: 0 or 0
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638489
  PTR: 637552
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637560
    no heap ptr of value: 34115 or 68230
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 637576; md: 637321
  PTR: 637584
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 637584; md: 637305
  PTR: 637592
    no heap ptr of value: 10 or 20
  PTR: 637600
    no heap ptr of value: 37632 or 75264
  PTR: 637608
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638489
    heap ptr: object already copied
    copied to: 637608; md: 638489
  PTR: 637616
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637624
    no heap ptr of value: 37673 or 75346
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    no heap ptr of value: 0 or 0
  PTR: 637664
    no heap ptr of value: 0 or 0
  PTR: 637672
    no heap ptr of value: 0 or 0
  PTR: 637680
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637680; md: 637249
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637720; md: 637217
  PTR: 637728
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637736
    no heap ptr of value: 37495 or 74990
  PTR: 637744
    no heap ptr of value: 34688 or 69376
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 0 or 0
  PTR: 637888
    no heap ptr of value: 0 or 0
  PTR: 637896
    no heap ptr of value: 0 or 0
  PTR: 637904
    no heap ptr of value: 0 or 0
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 1 or 2
  PTR: 637952
    no heap ptr of value: 34304 or 68608
  PTR: 637960
    no heap ptr of value: 1 or 2
  PTR: 637968
    no heap ptr of value: 37632 or 75264
  PTR: 637976
    no heap ptr of value: 0 or 0
  PTR: 637984
    no heap ptr of value: 0 or 0
  PTR: 637992
    no heap ptr of value: 0 or 0
  PTR: 638000
    no heap ptr of value: 0 or 0
  PTR: 638008
    no heap ptr of value: 0 or 0
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 55 or 110
  PTR: 638048
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 638056
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638064
    no heap ptr of value: 0 or 0
  PTR: 638072
    no heap ptr of value: 15 or 30
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 0 or 0
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    no heap ptr of value: 0 or 0
  PTR: 638112
    no heap ptr of value: 0 or 0
  PTR: 638120
    no heap ptr of value: 0 or 0
  PTR: 638128
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638128; md: 637249
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 9 or 18
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638168; md: 637217
  PTR: 638176
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638184
    no heap ptr of value: 37506 or 75012
  PTR: 638192
    no heap ptr of value: 34688 or 69376
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 0 or 0
  PTR: 638432
    no heap ptr of value: 0 or 0
  PTR: 638440
    no heap ptr of value: 0 or 0
  PTR: 638448
    no heap ptr of value: 0 or 0
  PTR: 638456
    no heap ptr of value: 0 or 0
  PTR: 638464
    no heap ptr of value: 0 or 0
  PTR: 638472
    no heap ptr of value: 0 or 0
  PTR: 638480
    no heap ptr of value: 0 or 0
  PTR: 638488
    no heap ptr of value: 3 or 6
  PTR: 638496
    no heap ptr of value: 33664 or 67328
  PTR: 638504
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 637321
    heap ptr: object already copied
    copied to: 638504; md: 637321
  PTR: 638512
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 637305
    heap ptr: object already copied
    copied to: 638512; md: 637305
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 18
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 637417
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 0
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 18
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 75012
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638520 154
RT_INVOKE START 638040 18
RT_INVOKE END 638040
9
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 637216
from end:   639264
to begin:   635152
to end:     637200
free_ptr:   639176
Starting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637337
  PTR: 637240 --> 637353
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637369
  PTR: 637272 --> 6
  PTR: 637280 --> 67328
  PTR: 637288 --> 637321
  PTR: 637296 --> 637305
  PTR: 637304 --> 2
  PTR: 637312 --> 18
  PTR: 637320 --> 2
  PTR: 637328 --> 637385
  PTR: 637336 --> 2
  PTR: 637344 --> 637385
  PTR: 637352 --> 2
  PTR: 637360 --> 20
  PTR: 637368 --> 2
  PTR: 637376 --> 637217
  PTR: 637384 --> 6
  PTR: 637392 --> 638521
  PTR: 637400 --> 638041
  PTR: 637408 --> 2
  PTR: 637416 --> 154
  PTR: 637424 --> 140262719322528
  PTR: 637432 --> 140262719322640
  PTR: 637440 --> 220
  PTR: 637448 --> 74
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 0
  PTR: 637488 --> 0
  PTR: 637496 --> 0
  PTR: 637504 --> 637249
  PTR: 637512 --> 0
  PTR: 637520 --> 0
  PTR: 637528 --> 0
  PTR: 637536 --> 0
  PTR: 637544 --> 638489
  PTR: 637552 --> 140262719322704
  PTR: 637560 --> 68230
  PTR: 637568 --> 0
  PTR: 637576 --> 637321
  PTR: 637584 --> 637305
  PTR: 637592 --> 20
  PTR: 637600 --> 75264
  PTR: 637608 --> 638489
  PTR: 637616 --> 140262719322816
  PTR: 637624 --> 75346
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 0
  PTR: 637664 --> 0
  PTR: 637672 --> 0
  PTR: 637680 --> 637249
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 637217
  PTR: 637728 --> 140262719322928
  PTR: 637736 --> 74990
  PTR: 637744 --> 69376
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 0
  PTR: 637888 --> 0
  PTR: 637896 --> 0
  PTR: 637904 --> 0
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 2
  PTR: 637952 --> 68608
  PTR: 637960 --> 2
  PTR: 637968 --> 75264
  PTR: 637976 --> 0
  PTR: 637984 --> 0
  PTR: 637992 --> 0
  PTR: 638000 --> 0
  PTR: 638008 --> 0
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 110
  PTR: 638048 --> 140262719322704
  PTR: 638056 --> 140262719322816
  PTR: 638064 --> 18
  PTR: 638072 --> 30
  PTR: 638080 --> 0
  PTR: 638088 --> 0
  PTR: 638096 --> 0
  PTR: 638104 --> 0
  PTR: 638112 --> 0
  PTR: 638120 --> 0
  PTR: 638128 --> 637249
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 18
  PTR: 638160 --> 0
  PTR: 638168 --> 637217
  PTR: 638176 --> 140262719322928
  PTR: 638184 --> 75012
  PTR: 638192 --> 69376
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 0
  PTR: 638432 --> 0
  PTR: 638440 --> 0
  PTR: 638448 --> 0
  PTR: 638456 --> 0
  PTR: 638464 --> 0
  PTR: 638472 --> 0
  PTR: 638480 --> 0
  PTR: 638488 --> 6
  PTR: 638496 --> 67328
  PTR: 638504 --> 637321
  PTR: 638512 --> 637305
  PTR: 638520 --> 154
  PTR: 638528 --> 140262719322528
  PTR: 638536 --> 140262719322640
  PTR: 638544 --> 0
  PTR: 638552 --> 74
  PTR: 638560 --> 0
  PTR: 638568 --> 0
  PTR: 638576 --> 0
  PTR: 638584 --> 0
  PTR: 638592 --> 0
  PTR: 638600 --> 0
  PTR: 638608 --> 637249
  PTR: 638616 --> 0
  PTR: 638624 --> 0
  PTR: 638632 --> 0
  PTR: 638640 --> 0
  PTR: 638648 --> 637273
  PTR: 638656 --> 140262719322704
  PTR: 638664 --> 68230
  PTR: 638672 --> 0
  PTR: 638680 --> 637321
  PTR: 638688 --> 637305
  PTR: 638696 --> 20
  PTR: 638704 --> 75264
  PTR: 638712 --> 637273
  PTR: 638720 --> 140262719322816
  PTR: 638728 --> 75346
  PTR: 638736 --> 0
  PTR: 638744 --> 0
  PTR: 638752 --> 0
  PTR: 638760 --> 0
  PTR: 638768 --> 0
  PTR: 638776 --> 0
  PTR: 638784 --> 637249
  PTR: 638792 --> 0
  PTR: 638800 --> 0
  PTR: 638808 --> 0
  PTR: 638816 --> 0
  PTR: 638824 --> 637217
  PTR: 638832 --> 140262719322928
  PTR: 638840 --> 74990
  PTR: 638848 --> 69376
  PTR: 638856 --> 0
  PTR: 638864 --> 0
  PTR: 638872 --> 0
  PTR: 638880 --> 0
  PTR: 638888 --> 0
  PTR: 638896 --> 0
  PTR: 638904 --> 0
  PTR: 638912 --> 0
  PTR: 638920 --> 0
  PTR: 638928 --> 0
  PTR: 638936 --> 0
  PTR: 638944 --> 0
  PTR: 638952 --> 0
  PTR: 638960 --> 0
  PTR: 638968 --> 0
  PTR: 638976 --> 0
  PTR: 638984 --> 0
  PTR: 638992 --> 0
  PTR: 639000 --> 0
  PTR: 639008 --> 0
  PTR: 639016 --> 0
  PTR: 639024 --> 0
  PTR: 639032 --> 0
  PTR: 639040 --> 0
  PTR: 639048 --> 2
  PTR: 639056 --> 68608
  PTR: 639064 --> 2
  PTR: 639072 --> 75264
  PTR: 639080 --> 0
  PTR: 639088 --> 0
  PTR: 639096 --> 0
  PTR: 639104 --> 0
  PTR: 639112 --> 0
  PTR: 639120 --> 0
  PTR: 639128 --> 0
  PTR: 639136 --> 0
  PTR: 639144 --> 2
  PTR: 639152 --> 68608
  PTR: 639160 --> 2
  PTR: 639168 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37515 or 75030
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637216 -> 635153
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 9 or 18
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 637248 -> 635185
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 635152
  free_ptr: 635208
  PTR: 635152
    no heap ptr of value: 3 or 6
  PTR: 635160
    no heap ptr of value: 34432 or 68864
  PTR: 635168
    OBJ PTR: 637337
    OBJ PTR: 637336 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637336 -> 635209
  PTR: 635176
    OBJ PTR: 637353
    OBJ PTR: 637352 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637352 -> 635225
  PTR: 635184
    no heap ptr of value: 2 or 4
  PTR: 635192
    no heap ptr of value: 34560 or 69120
  PTR: 635200
    OBJ PTR: 637369
    OBJ PTR: 637368 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637368 -> 635241
  PTR: 635208
    no heap ptr of value: 1 or 2
  PTR: 635216
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637384 -> 635257
  PTR: 635224
    no heap ptr of value: 1 or 2
  PTR: 635232
    no heap ptr of value: 10 or 20
  PTR: 635240
    no heap ptr of value: 1 or 2
  PTR: 635248
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635248; md: 635153
  PTR: 635256
    no heap ptr of value: 3 or 6
  PTR: 635264
    OBJ PTR: 638521
    OBJ PTR: 638520 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 638520 -> 635289
  PTR: 635272
    OBJ PTR: 638041
    OBJ PTR: 638040 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 638040 -> 635913
  PTR: 635280
    no heap ptr of value: 1 or 2
  PTR: 635288
    no heap ptr of value: 77 or 154
  PTR: 635296
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 635304
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 37 or 74
  PTR: 635328
    no heap ptr of value: 0 or 0
  PTR: 635336
    no heap ptr of value: 0 or 0
  PTR: 635344
    no heap ptr of value: 0 or 0
  PTR: 635352
    no heap ptr of value: 0 or 0
  PTR: 635360
    no heap ptr of value: 0 or 0
  PTR: 635368
    no heap ptr of value: 0 or 0
  PTR: 635376
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635376; md: 635185
  PTR: 635384
    no heap ptr of value: 0 or 0
  PTR: 635392
    no heap ptr of value: 0 or 0
  PTR: 635400
    no heap ptr of value: 0 or 0
  PTR: 635408
    no heap ptr of value: 0 or 0
  PTR: 635416
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 637272 -> 636361
  PTR: 635424
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635432
    no heap ptr of value: 34115 or 68230
  PTR: 635440
    no heap ptr of value: 0 or 0
  PTR: 635448
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637320 -> 636393
  PTR: 635456
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 637304 -> 636409
  PTR: 635464
    no heap ptr of value: 10 or 20
  PTR: 635472
    no heap ptr of value: 37632 or 75264
  PTR: 635480
    OBJ PTR: 637273
    OBJ PTR: 637272 -> 636361
    heap ptr: object already copied
    copied to: 635480; md: 636361
  PTR: 635488
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635496
    no heap ptr of value: 37673 or 75346
  PTR: 635504
    no heap ptr of value: 0 or 0
  PTR: 635512
    no heap ptr of value: 0 or 0
  PTR: 635520
    no heap ptr of value: 0 or 0
  PTR: 635528
    no heap ptr of value: 0 or 0
  PTR: 635536
    no heap ptr of value: 0 or 0
  PTR: 635544
    no heap ptr of value: 0 or 0
  PTR: 635552
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 635552; md: 635185
  PTR: 635560
    no heap ptr of value: 0 or 0
  PTR: 635568
    no heap ptr of value: 0 or 0
  PTR: 635576
    no heap ptr of value: 0 or 0
  PTR: 635584
    no heap ptr of value: 0 or 0
  PTR: 635592
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 635592; md: 635153
  PTR: 635600
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 635608
    no heap ptr of value: 37495 or 74990
  PTR: 635616
    no heap ptr of value: 34688 or 69376
  PTR: 635624
    no heap ptr of value: 0 or 0
  PTR: 635632
    no heap ptr of value: 0 or 0
  PTR: 635640
    no heap ptr of value: 0 or 0
  PTR: 635648
    no heap ptr of value: 0 or 0
  PTR: 635656
    no heap ptr of value: 0 or 0
  PTR: 635664
    no heap ptr of value: 0 or 0
  PTR: 635672
    no heap ptr of value: 0 or 0
  PTR: 635680
    no heap ptr of value: 0 or 0
  PTR: 635688
    no heap ptr of value: 0 or 0
  PTR: 635696
    no heap ptr of value: 0 or 0
  PTR: 635704
    no heap ptr of value: 0 or 0
  PTR: 635712
    no heap ptr of value: 0 or 0
  PTR: 635720
    no heap ptr of value: 0 or 0
  PTR: 635728
    no heap ptr of value: 0 or 0
  PTR: 635736
    no heap ptr of value: 0 or 0
  PTR: 635744
    no heap ptr of value: 0 or 0
  PTR: 635752
    no heap ptr of value: 0 or 0
  PTR: 635760
    no heap ptr of value: 0 or 0
  PTR: 635768
    no heap ptr of value: 0 or 0
  PTR: 635776
    no heap ptr of value: 0 or 0
  PTR: 635784
    no heap ptr of value: 0 or 0
  PTR: 635792
    no heap ptr of value: 0 or 0
  PTR: 635800
    no heap ptr of value: 0 or 0
  PTR: 635808
    no heap ptr of value: 0 or 0
  PTR: 635816
    no heap ptr of value: 1 or 2
  PTR: 635824
    no heap ptr of value: 34304 or 68608
  PTR: 635832
    no heap ptr of value: 1 or 2
  PTR: 635840
    no heap ptr of value: 37632 or 75264
  PTR: 635848
    no heap ptr of value: 0 or 0
  PTR: 635856
    no heap ptr of value: 0 or 0
  PTR: 635864
    no heap ptr of value: 0 or 0
  PTR: 635872
    no heap ptr of value: 0 or 0
  PTR: 635880
    no heap ptr of value: 0 or 0
  PTR: 635888
    no heap ptr of value: 0 or 0
  PTR: 635896
    no heap ptr of value: 0 or 0
  PTR: 635904
    no heap ptr of value: 0 or 0
  PTR: 635912
    no heap ptr of value: 55 or 110
  PTR: 635920
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 635928
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 635936
    no heap ptr of value: 9 or 18
  PTR: 635944
    no heap ptr of value: 15 or 30
  PTR: 635952
    no heap ptr of value: 0 or 0
  PTR: 635960
    no heap ptr of value: 0 or 0
  PTR: 635968
    no heap ptr of value: 0 or 0
  PTR: 635976
    no heap ptr of value: 0 or 0
  PTR: 635984
    no heap ptr of value: 0 or 0
  PTR: 635992
    no heap ptr of value: 0 or 0
  PTR: 636000
    OBJ PTR: 637249
    OBJ PTR: 637248 -> 635185
    heap ptr: object already copied
    copied to: 636000; md: 635185
  PTR: 636008
    no heap ptr of value: 0 or 0
  PTR: 636016
    no heap ptr of value: 0 or 0
  PTR: 636024
    no heap ptr of value: 9 or 18
  PTR: 636032
    no heap ptr of value: 0 or 0
  PTR: 636040
    OBJ PTR: 637217
    OBJ PTR: 637216 -> 635153
    heap ptr: object already copied
    copied to: 636040; md: 635153
  PTR: 636048
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 636056
    no heap ptr of value: 37506 or 75012
  PTR: 636064
    no heap ptr of value: 34688 or 69376
  PTR: 636072
    no heap ptr of value: 0 or 0
  PTR: 636080
    no heap ptr of value: 0 or 0
  PTR: 636088
    no heap ptr of value: 0 or 0
  PTR: 636096
    no heap ptr of value: 0 or 0
  PTR: 636104
    no heap ptr of value: 0 or 0
  PTR: 636112
    no heap ptr of value: 0 or 0
  PTR: 636120
    no heap ptr of value: 0 or 0
  PTR: 636128
    no heap ptr of value: 0 or 0
  PTR: 636136
    no heap ptr of value: 0 or 0
  PTR: 636144
    no heap ptr of value: 0 or 0
  PTR: 636152
    no heap ptr of value: 0 or 0
  PTR: 636160
    no heap ptr of value: 0 or 0
  PTR: 636168
    no heap ptr of value: 0 or 0
  PTR: 636176
    no heap ptr of value: 0 or 0
  PTR: 636184
    no heap ptr of value: 0 or 0
  PTR: 636192
    no heap ptr of value: 0 or 0
  PTR: 636200
    no heap ptr of value: 0 or 0
  PTR: 636208
    no heap ptr of value: 0 or 0
  PTR: 636216
    no heap ptr of value: 0 or 0
  PTR: 636224
    no heap ptr of value: 0 or 0
  PTR: 636232
    no heap ptr of value: 0 or 0
  PTR: 636240
    no heap ptr of value: 0 or 0
  PTR: 636248
    no heap ptr of value: 0 or 0
  PTR: 636256
    no heap ptr of value: 0 or 0
  PTR: 636264
    no heap ptr of value: 0 or 0
  PTR: 636272
    no heap ptr of value: 0 or 0
  PTR: 636280
    no heap ptr of value: 0 or 0
  PTR: 636288
    no heap ptr of value: 0 or 0
  PTR: 636296
    no heap ptr of value: 0 or 0
  PTR: 636304
    no heap ptr of value: 0 or 0
  PTR: 636312
    no heap ptr of value: 0 or 0
  PTR: 636320
    no heap ptr of value: 0 or 0
  PTR: 636328
    no heap ptr of value: 0 or 0
  PTR: 636336
    no heap ptr of value: 0 or 0
  PTR: 636344
    no heap ptr of value: 0 or 0
  PTR: 636352
    no heap ptr of value: 0 or 0
  PTR: 636360
    no heap ptr of value: 3 or 6
  PTR: 636368
    no heap ptr of value: 33664 or 67328
  PTR: 636376
    OBJ PTR: 637321
    OBJ PTR: 637320 -> 636393
    heap ptr: object already copied
    copied to: 636376; md: 636393
  PTR: 636384
    OBJ PTR: 637305
    OBJ PTR: 637304 -> 636409
    heap ptr: object already copied
    copied to: 636384; md: 636409
  PTR: 636392
    no heap ptr of value: 1 or 2
  PTR: 636400
    OBJ PTR: 637385
    OBJ PTR: 637384 -> 635257
    heap ptr: object already copied
    copied to: 636400; md: 635257
  PTR: 636408
    no heap ptr of value: 1 or 2
  PTR: 636416
    no heap ptr of value: 9 or 18
Resulting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 635913
  PTR: 635280 --> 2
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 0
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 18
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 18
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 75012
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 18
––––––––––––––––––––––––––––––––
RT_CAPTURE END 636424 110
RT_INVOKE START 635288 220
RT_INVOKE END 635288
RT_INVOKE START 636424 18446744073709551614
RT_INVOKE END 636424
-1
RT_CAPTURE START 140262719322704
sp: 140262719322704  fp: 140262719322816

–––––––––– gc_collect ––––––––––
from begin: 635152
from end:   637200
to begin:   637216
to end:     639264
free_ptr:   636936
Starting heap:
  PTR: 635152 --> 6
  PTR: 635160 --> 68864
  PTR: 635168 --> 635209
  PTR: 635176 --> 635225
  PTR: 635184 --> 4
  PTR: 635192 --> 69120
  PTR: 635200 --> 635241
  PTR: 635208 --> 2
  PTR: 635216 --> 635257
  PTR: 635224 --> 2
  PTR: 635232 --> 20
  PTR: 635240 --> 2
  PTR: 635248 --> 635153
  PTR: 635256 --> 6
  PTR: 635264 --> 635289
  PTR: 635272 --> 636425
  PTR: 635280 --> 4
  PTR: 635288 --> 154
  PTR: 635296 --> 140262719322528
  PTR: 635304 --> 140262719322640
  PTR: 635312 --> 220
  PTR: 635320 --> 74
  PTR: 635328 --> 0
  PTR: 635336 --> 0
  PTR: 635344 --> 0
  PTR: 635352 --> 0
  PTR: 635360 --> 0
  PTR: 635368 --> 0
  PTR: 635376 --> 635185
  PTR: 635384 --> 0
  PTR: 635392 --> 0
  PTR: 635400 --> 0
  PTR: 635408 --> 0
  PTR: 635416 --> 636361
  PTR: 635424 --> 140262719322704
  PTR: 635432 --> 68230
  PTR: 635440 --> 0
  PTR: 635448 --> 636393
  PTR: 635456 --> 636409
  PTR: 635464 --> 20
  PTR: 635472 --> 75264
  PTR: 635480 --> 636361
  PTR: 635488 --> 140262719322816
  PTR: 635496 --> 75346
  PTR: 635504 --> 0
  PTR: 635512 --> 0
  PTR: 635520 --> 0
  PTR: 635528 --> 0
  PTR: 635536 --> 0
  PTR: 635544 --> 0
  PTR: 635552 --> 635185
  PTR: 635560 --> 0
  PTR: 635568 --> 0
  PTR: 635576 --> 0
  PTR: 635584 --> 0
  PTR: 635592 --> 635153
  PTR: 635600 --> 140262719322928
  PTR: 635608 --> 74990
  PTR: 635616 --> 69376
  PTR: 635624 --> 0
  PTR: 635632 --> 0
  PTR: 635640 --> 0
  PTR: 635648 --> 0
  PTR: 635656 --> 0
  PTR: 635664 --> 0
  PTR: 635672 --> 0
  PTR: 635680 --> 0
  PTR: 635688 --> 0
  PTR: 635696 --> 0
  PTR: 635704 --> 0
  PTR: 635712 --> 0
  PTR: 635720 --> 0
  PTR: 635728 --> 0
  PTR: 635736 --> 0
  PTR: 635744 --> 0
  PTR: 635752 --> 0
  PTR: 635760 --> 0
  PTR: 635768 --> 0
  PTR: 635776 --> 0
  PTR: 635784 --> 0
  PTR: 635792 --> 0
  PTR: 635800 --> 0
  PTR: 635808 --> 0
  PTR: 635816 --> 2
  PTR: 635824 --> 68608
  PTR: 635832 --> 2
  PTR: 635840 --> 75264
  PTR: 635848 --> 0
  PTR: 635856 --> 0
  PTR: 635864 --> 0
  PTR: 635872 --> 0
  PTR: 635880 --> 0
  PTR: 635888 --> 0
  PTR: 635896 --> 0
  PTR: 635904 --> 0
  PTR: 635912 --> 110
  PTR: 635920 --> 140262719322704
  PTR: 635928 --> 140262719322816
  PTR: 635936 --> 18
  PTR: 635944 --> 30
  PTR: 635952 --> 0
  PTR: 635960 --> 0
  PTR: 635968 --> 0
  PTR: 635976 --> 0
  PTR: 635984 --> 0
  PTR: 635992 --> 0
  PTR: 636000 --> 635185
  PTR: 636008 --> 0
  PTR: 636016 --> 0
  PTR: 636024 --> 18
  PTR: 636032 --> 0
  PTR: 636040 --> 635153
  PTR: 636048 --> 140262719322928
  PTR: 636056 --> 75012
  PTR: 636064 --> 69376
  PTR: 636072 --> 0
  PTR: 636080 --> 0
  PTR: 636088 --> 0
  PTR: 636096 --> 0
  PTR: 636104 --> 0
  PTR: 636112 --> 0
  PTR: 636120 --> 0
  PTR: 636128 --> 0
  PTR: 636136 --> 0
  PTR: 636144 --> 0
  PTR: 636152 --> 0
  PTR: 636160 --> 0
  PTR: 636168 --> 0
  PTR: 636176 --> 0
  PTR: 636184 --> 0
  PTR: 636192 --> 0
  PTR: 636200 --> 0
  PTR: 636208 --> 0
  PTR: 636216 --> 0
  PTR: 636224 --> 0
  PTR: 636232 --> 0
  PTR: 636240 --> 0
  PTR: 636248 --> 0
  PTR: 636256 --> 0
  PTR: 636264 --> 0
  PTR: 636272 --> 0
  PTR: 636280 --> 0
  PTR: 636288 --> 0
  PTR: 636296 --> 0
  PTR: 636304 --> 0
  PTR: 636312 --> 0
  PTR: 636320 --> 0
  PTR: 636328 --> 0
  PTR: 636336 --> 0
  PTR: 636344 --> 0
  PTR: 636352 --> 0
  PTR: 636360 --> 6
  PTR: 636368 --> 67328
  PTR: 636376 --> 636393
  PTR: 636384 --> 636409
  PTR: 636392 --> 2
  PTR: 636400 --> 635257
  PTR: 636408 --> 2
  PTR: 636416 --> 20
  PTR: 636424 --> 110
  PTR: 636432 --> 140262719322704
  PTR: 636440 --> 140262719322816
  PTR: 636448 --> 18446744073709551614
  PTR: 636456 --> 30
  PTR: 636464 --> 0
  PTR: 636472 --> 0
  PTR: 636480 --> 0
  PTR: 636488 --> 0
  PTR: 636496 --> 0
  PTR: 636504 --> 0
  PTR: 636512 --> 635185
  PTR: 636520 --> 0
  PTR: 636528 --> 0
  PTR: 636536 --> 18
  PTR: 636544 --> 0
  PTR: 636552 --> 635153
  PTR: 636560 --> 140262719322928
  PTR: 636568 --> 75030
  PTR: 636576 --> 69376
  PTR: 636584 --> 0
  PTR: 636592 --> 0
  PTR: 636600 --> 0
  PTR: 636608 --> 0
  PTR: 636616 --> 0
  PTR: 636624 --> 0
  PTR: 636632 --> 0
  PTR: 636640 --> 0
  PTR: 636648 --> 0
  PTR: 636656 --> 0
  PTR: 636664 --> 0
  PTR: 636672 --> 0
  PTR: 636680 --> 0
  PTR: 636688 --> 0
  PTR: 636696 --> 0
  PTR: 636704 --> 0
  PTR: 636712 --> 0
  PTR: 636720 --> 0
  PTR: 636728 --> 0
  PTR: 636736 --> 0
  PTR: 636744 --> 0
  PTR: 636752 --> 0
  PTR: 636760 --> 0
  PTR: 636768 --> 0
  PTR: 636776 --> 0
  PTR: 636784 --> 0
  PTR: 636792 --> 0
  PTR: 636800 --> 0
  PTR: 636808 --> 0
  PTR: 636816 --> 0
  PTR: 636824 --> 0
  PTR: 636832 --> 0
  PTR: 636840 --> 0
  PTR: 636848 --> 0
  PTR: 636856 --> 0
  PTR: 636864 --> 0
  PTR: 636872 --> 2
  PTR: 636880 --> 67584
  PTR: 636888 --> 2
  PTR: 636896 --> 635257
  PTR: 636904 --> 2
  PTR: 636912 --> 0
  PTR: 636920 --> 2
  PTR: 636928 --> 75264
Scanning stack...
  PTR: 140262719322816
    no heap ptr of value: 34688 or 69376
  PTR: 140262719322808
    no heap ptr of value: 37524 or 75048
  PTR: 140262719322800
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 140262719322792
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635152 -> 637217
  PTR: 140262719322784
    no heap ptr of value: 0 or 0
  PTR: 140262719322776
    no heap ptr of value: 9 or 18
  PTR: 140262719322768
    no heap ptr of value: 0 or 0
  PTR: 140262719322760
    no heap ptr of value: 0 or 0
  PTR: 140262719322752
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 635184 -> 637249
  PTR: 140262719322744
    no heap ptr of value: 0 or 0
  PTR: 140262719322736
    no heap ptr of value: 0 or 0
  PTR: 140262719322728
    no heap ptr of value: 0 or 0
  PTR: 140262719322720
    no heap ptr of value: 0 or 0
  PTR: 140262719322712
    no heap ptr of value: 0 or 0
  PTR: 140262719322704
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 637216
  free_ptr: 637272
  PTR: 637216
    no heap ptr of value: 3 or 6
  PTR: 637224
    no heap ptr of value: 34432 or 68864
  PTR: 637232
    OBJ PTR: 635209
    OBJ PTR: 635208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635208 -> 637273
  PTR: 637240
    OBJ PTR: 635225
    OBJ PTR: 635224 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635224 -> 637289
  PTR: 637248
    no heap ptr of value: 2 or 4
  PTR: 637256
    no heap ptr of value: 34560 or 69120
  PTR: 637264
    OBJ PTR: 635241
    OBJ PTR: 635240 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 635240 -> 637305
  PTR: 637272
    no heap ptr of value: 1 or 2
  PTR: 637280
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 635256 -> 637321
  PTR: 637288
    no heap ptr of value: 1 or 2
  PTR: 637296
    no heap ptr of value: 10 or 20
  PTR: 637304
    no heap ptr of value: 1 or 2
  PTR: 637312
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637312; md: 637217
  PTR: 637320
    no heap ptr of value: 3 or 6
  PTR: 637328
    OBJ PTR: 635289
    OBJ PTR: 635288 -> 154
    heap ptr: copying object of 78 words...
    heap ptr: object 635288 -> 637353
  PTR: 637336
    OBJ PTR: 636425
    OBJ PTR: 636424 -> 110
    heap ptr: copying object of 56 words...
    heap ptr: object 636424 -> 637977
  PTR: 637344
    no heap ptr of value: 2 or 4
  PTR: 637352
    no heap ptr of value: 77 or 154
  PTR: 637360
    no heap ptr of value: 70131359661264 or 140262719322528
  PTR: 637368
    no heap ptr of value: 70131359661320 or 140262719322640
  PTR: 637376
    no heap ptr of value: 110 or 220
  PTR: 637384
    no heap ptr of value: 37 or 74
  PTR: 637392
    no heap ptr of value: 0 or 0
  PTR: 637400
    no heap ptr of value: 0 or 0
  PTR: 637408
    no heap ptr of value: 0 or 0
  PTR: 637416
    no heap ptr of value: 0 or 0
  PTR: 637424
    no heap ptr of value: 0 or 0
  PTR: 637432
    no heap ptr of value: 0 or 0
  PTR: 637440
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637440; md: 637249
  PTR: 637448
    no heap ptr of value: 0 or 0
  PTR: 637456
    no heap ptr of value: 0 or 0
  PTR: 637464
    no heap ptr of value: 0 or 0
  PTR: 637472
    no heap ptr of value: 0 or 0
  PTR: 637480
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 6
    heap ptr: copying object of 4 words...
    heap ptr: object 636360 -> 638425
  PTR: 637488
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637496
    no heap ptr of value: 34115 or 68230
  PTR: 637504
    no heap ptr of value: 0 or 0
  PTR: 637512
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636392 -> 638457
  PTR: 637520
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 636408 -> 638473
  PTR: 637528
    no heap ptr of value: 10 or 20
  PTR: 637536
    no heap ptr of value: 37632 or 75264
  PTR: 637544
    OBJ PTR: 636361
    OBJ PTR: 636360 -> 638425
    heap ptr: object already copied
    copied to: 637544; md: 638425
  PTR: 637552
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 637560
    no heap ptr of value: 37673 or 75346
  PTR: 637568
    no heap ptr of value: 0 or 0
  PTR: 637576
    no heap ptr of value: 0 or 0
  PTR: 637584
    no heap ptr of value: 0 or 0
  PTR: 637592
    no heap ptr of value: 0 or 0
  PTR: 637600
    no heap ptr of value: 0 or 0
  PTR: 637608
    no heap ptr of value: 0 or 0
  PTR: 637616
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 637616; md: 637249
  PTR: 637624
    no heap ptr of value: 0 or 0
  PTR: 637632
    no heap ptr of value: 0 or 0
  PTR: 637640
    no heap ptr of value: 0 or 0
  PTR: 637648
    no heap ptr of value: 0 or 0
  PTR: 637656
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 637656; md: 637217
  PTR: 637664
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 637672
    no heap ptr of value: 37495 or 74990
  PTR: 637680
    no heap ptr of value: 34688 or 69376
  PTR: 637688
    no heap ptr of value: 0 or 0
  PTR: 637696
    no heap ptr of value: 0 or 0
  PTR: 637704
    no heap ptr of value: 0 or 0
  PTR: 637712
    no heap ptr of value: 0 or 0
  PTR: 637720
    no heap ptr of value: 0 or 0
  PTR: 637728
    no heap ptr of value: 0 or 0
  PTR: 637736
    no heap ptr of value: 0 or 0
  PTR: 637744
    no heap ptr of value: 0 or 0
  PTR: 637752
    no heap ptr of value: 0 or 0
  PTR: 637760
    no heap ptr of value: 0 or 0
  PTR: 637768
    no heap ptr of value: 0 or 0
  PTR: 637776
    no heap ptr of value: 0 or 0
  PTR: 637784
    no heap ptr of value: 0 or 0
  PTR: 637792
    no heap ptr of value: 0 or 0
  PTR: 637800
    no heap ptr of value: 0 or 0
  PTR: 637808
    no heap ptr of value: 0 or 0
  PTR: 637816
    no heap ptr of value: 0 or 0
  PTR: 637824
    no heap ptr of value: 0 or 0
  PTR: 637832
    no heap ptr of value: 0 or 0
  PTR: 637840
    no heap ptr of value: 0 or 0
  PTR: 637848
    no heap ptr of value: 0 or 0
  PTR: 637856
    no heap ptr of value: 0 or 0
  PTR: 637864
    no heap ptr of value: 0 or 0
  PTR: 637872
    no heap ptr of value: 0 or 0
  PTR: 637880
    no heap ptr of value: 1 or 2
  PTR: 637888
    no heap ptr of value: 34304 or 68608
  PTR: 637896
    no heap ptr of value: 1 or 2
  PTR: 637904
    no heap ptr of value: 37632 or 75264
  PTR: 637912
    no heap ptr of value: 0 or 0
  PTR: 637920
    no heap ptr of value: 0 or 0
  PTR: 637928
    no heap ptr of value: 0 or 0
  PTR: 637936
    no heap ptr of value: 0 or 0
  PTR: 637944
    no heap ptr of value: 0 or 0
  PTR: 637952
    no heap ptr of value: 0 or 0
  PTR: 637960
    no heap ptr of value: 0 or 0
  PTR: 637968
    no heap ptr of value: 0 or 0
  PTR: 637976
    no heap ptr of value: 55 or 110
  PTR: 637984
    no heap ptr of value: 70131359661352 or 140262719322704
  PTR: 637992
    no heap ptr of value: 70131359661408 or 140262719322816
  PTR: 638000
    no heap ptr of value: 18446744073709551615 or 18446744073709551614
  PTR: 638008
    no heap ptr of value: 15 or 30
  PTR: 638016
    no heap ptr of value: 0 or 0
  PTR: 638024
    no heap ptr of value: 0 or 0
  PTR: 638032
    no heap ptr of value: 0 or 0
  PTR: 638040
    no heap ptr of value: 0 or 0
  PTR: 638048
    no heap ptr of value: 0 or 0
  PTR: 638056
    no heap ptr of value: 0 or 0
  PTR: 638064
    OBJ PTR: 635185
    OBJ PTR: 635184 -> 637249
    heap ptr: object already copied
    copied to: 638064; md: 637249
  PTR: 638072
    no heap ptr of value: 0 or 0
  PTR: 638080
    no heap ptr of value: 0 or 0
  PTR: 638088
    no heap ptr of value: 9 or 18
  PTR: 638096
    no heap ptr of value: 0 or 0
  PTR: 638104
    OBJ PTR: 635153
    OBJ PTR: 635152 -> 637217
    heap ptr: object already copied
    copied to: 638104; md: 637217
  PTR: 638112
    no heap ptr of value: 70131359661464 or 140262719322928
  PTR: 638120
    no heap ptr of value: 37515 or 75030
  PTR: 638128
    no heap ptr of value: 34688 or 69376
  PTR: 638136
    no heap ptr of value: 0 or 0
  PTR: 638144
    no heap ptr of value: 0 or 0
  PTR: 638152
    no heap ptr of value: 0 or 0
  PTR: 638160
    no heap ptr of value: 0 or 0
  PTR: 638168
    no heap ptr of value: 0 or 0
  PTR: 638176
    no heap ptr of value: 0 or 0
  PTR: 638184
    no heap ptr of value: 0 or 0
  PTR: 638192
    no heap ptr of value: 0 or 0
  PTR: 638200
    no heap ptr of value: 0 or 0
  PTR: 638208
    no heap ptr of value: 0 or 0
  PTR: 638216
    no heap ptr of value: 0 or 0
  PTR: 638224
    no heap ptr of value: 0 or 0
  PTR: 638232
    no heap ptr of value: 0 or 0
  PTR: 638240
    no heap ptr of value: 0 or 0
  PTR: 638248
    no heap ptr of value: 0 or 0
  PTR: 638256
    no heap ptr of value: 0 or 0
  PTR: 638264
    no heap ptr of value: 0 or 0
  PTR: 638272
    no heap ptr of value: 0 or 0
  PTR: 638280
    no heap ptr of value: 0 or 0
  PTR: 638288
    no heap ptr of value: 0 or 0
  PTR: 638296
    no heap ptr of value: 0 or 0
  PTR: 638304
    no heap ptr of value: 0 or 0
  PTR: 638312
    no heap ptr of value: 0 or 0
  PTR: 638320
    no heap ptr of value: 0 or 0
  PTR: 638328
    no heap ptr of value: 0 or 0
  PTR: 638336
    no heap ptr of value: 0 or 0
  PTR: 638344
    no heap ptr of value: 0 or 0
  PTR: 638352
    no heap ptr of value: 0 or 0
  PTR: 638360
    no heap ptr of value: 0 or 0
  PTR: 638368
    no heap ptr of value: 0 or 0
  PTR: 638376
    no heap ptr of value: 0 or 0
  PTR: 638384
    no heap ptr of value: 0 or 0
  PTR: 638392
    no heap ptr of value: 0 or 0
  PTR: 638400
    no heap ptr of value: 0 or 0
  PTR: 638408
    no heap ptr of value: 0 or 0
  PTR: 638416
    no heap ptr of value: 0 or 0
  PTR: 638424
    no heap ptr of value: 3 or 6
  PTR: 638432
    no heap ptr of value: 33664 or 67328
  PTR: 638440
    OBJ PTR: 636393
    OBJ PTR: 636392 -> 638457
    heap ptr: object already copied
    copied to: 638440; md: 638457
  PTR: 638448
    OBJ PTR: 636409
    OBJ PTR: 636408 -> 638473
    heap ptr: object already copied
    copied to: 638448; md: 638473
  PTR: 638456
    no heap ptr of value: 1 or 2
  PTR: 638464
    OBJ PTR: 635257
    OBJ PTR: 635256 -> 637321
    heap ptr: object already copied
    copied to: 638464; md: 637321
  PTR: 638472
    no heap ptr of value: 1 or 2
  PTR: 638480
    no heap ptr of value: 10 or 20
Resulting heap:
  PTR: 637216 --> 6
  PTR: 637224 --> 68864
  PTR: 637232 --> 637273
  PTR: 637240 --> 637289
  PTR: 637248 --> 4
  PTR: 637256 --> 69120
  PTR: 637264 --> 637305
  PTR: 637272 --> 2
  PTR: 637280 --> 637321
  PTR: 637288 --> 2
  PTR: 637296 --> 20
  PTR: 637304 --> 2
  PTR: 637312 --> 637217
  PTR: 637320 --> 6
  PTR: 637328 --> 637353
  PTR: 637336 --> 637977
  PTR: 637344 --> 4
  PTR: 637352 --> 154
  PTR: 637360 --> 140262719322528
  PTR: 637368 --> 140262719322640
  PTR: 637376 --> 220
  PTR: 637384 --> 74
  PTR: 637392 --> 0
  PTR: 637400 --> 0
  PTR: 637408 --> 0
  PTR: 637416 --> 0
  PTR: 637424 --> 0
  PTR: 637432 --> 0
  PTR: 637440 --> 637249
  PTR: 637448 --> 0
  PTR: 637456 --> 0
  PTR: 637464 --> 0
  PTR: 637472 --> 0
  PTR: 637480 --> 638425
  PTR: 637488 --> 140262719322704
  PTR: 637496 --> 68230
  PTR: 637504 --> 0
  PTR: 637512 --> 638457
  PTR: 637520 --> 638473
  PTR: 637528 --> 20
  PTR: 637536 --> 75264
  PTR: 637544 --> 638425
  PTR: 637552 --> 140262719322816
  PTR: 637560 --> 75346
  PTR: 637568 --> 0
  PTR: 637576 --> 0
  PTR: 637584 --> 0
  PTR: 637592 --> 0
  PTR: 637600 --> 0
  PTR: 637608 --> 0
  PTR: 637616 --> 637249
  PTR: 637624 --> 0
  PTR: 637632 --> 0
  PTR: 637640 --> 0
  PTR: 637648 --> 0
  PTR: 637656 --> 637217
  PTR: 637664 --> 140262719322928
  PTR: 637672 --> 74990
  PTR: 637680 --> 69376
  PTR: 637688 --> 0
  PTR: 637696 --> 0
  PTR: 637704 --> 0
  PTR: 637712 --> 0
  PTR: 637720 --> 0
  PTR: 637728 --> 0
  PTR: 637736 --> 0
  PTR: 637744 --> 0
  PTR: 637752 --> 0
  PTR: 637760 --> 0
  PTR: 637768 --> 0
  PTR: 637776 --> 0
  PTR: 637784 --> 0
  PTR: 637792 --> 0
  PTR: 637800 --> 0
  PTR: 637808 --> 0
  PTR: 637816 --> 0
  PTR: 637824 --> 0
  PTR: 637832 --> 0
  PTR: 637840 --> 0
  PTR: 637848 --> 0
  PTR: 637856 --> 0
  PTR: 637864 --> 0
  PTR: 637872 --> 0
  PTR: 637880 --> 2
  PTR: 637888 --> 68608
  PTR: 637896 --> 2
  PTR: 637904 --> 75264
  PTR: 637912 --> 0
  PTR: 637920 --> 0
  PTR: 637928 --> 0
  PTR: 637936 --> 0
  PTR: 637944 --> 0
  PTR: 637952 --> 0
  PTR: 637960 --> 0
  PTR: 637968 --> 0
  PTR: 637976 --> 110
  PTR: 637984 --> 140262719322704
  PTR: 637992 --> 140262719322816
  PTR: 638000 --> 18446744073709551614
  PTR: 638008 --> 30
  PTR: 638016 --> 0
  PTR: 638024 --> 0
  PTR: 638032 --> 0
  PTR: 638040 --> 0
  PTR: 638048 --> 0
  PTR: 638056 --> 0
  PTR: 638064 --> 637249
  PTR: 638072 --> 0
  PTR: 638080 --> 0
  PTR: 638088 --> 18
  PTR: 638096 --> 0
  PTR: 638104 --> 637217
  PTR: 638112 --> 140262719322928
  PTR: 638120 --> 75030
  PTR: 638128 --> 69376
  PTR: 638136 --> 0
  PTR: 638144 --> 0
  PTR: 638152 --> 0
  PTR: 638160 --> 0
  PTR: 638168 --> 0
  PTR: 638176 --> 0
  PTR: 638184 --> 0
  PTR: 638192 --> 0
  PTR: 638200 --> 0
  PTR: 638208 --> 0
  PTR: 638216 --> 0
  PTR: 638224 --> 0
  PTR: 638232 --> 0
  PTR: 638240 --> 0
  PTR: 638248 --> 0
  PTR: 638256 --> 0
  PTR: 638264 --> 0
  PTR: 638272 --> 0
  PTR: 638280 --> 0
  PTR: 638288 --> 0
  PTR: 638296 --> 0
  PTR: 638304 --> 0
  PTR: 638312 --> 0
  PTR: 638320 --> 0
  PTR: 638328 --> 0
  PTR: 638336 --> 0
  PTR: 638344 --> 0
  PTR: 638352 --> 0
  PTR: 638360 --> 0
  PTR: 638368 --> 0
  PTR: 638376 --> 0
  PTR: 638384 --> 0
  PTR: 638392 --> 0
  PTR: 638400 --> 0
  PTR: 638408 --> 0
  PTR: 638416 --> 0
  PTR: 638424 --> 6
  PTR: 638432 --> 67328
  PTR: 638440 --> 638457
  PTR: 638448 --> 638473
  PTR: 638456 --> 2
  PTR: 638464 --> 637321
  PTR: 638472 --> 2
  PTR: 638480 --> 20
––––––––––––––––––––––––––––––––
RT_CAPTURE END 638488 110
-1


–––––––––– gc_init ––––––––––
Initial space size in words: 16
gc_fromspace_begin: 632512
gc_tospace_begin: 632656
rt_reset_context: 632464
––––––––––––––––––––––––––––––
RT_PUSH_DELIM: 140199662451376 140199662451344 76602 632800
RT_CAPTURE_DELIM START

–––––––––– gc_collect ––––––––––
from begin: 632512
from end:   632640
to begin:   632656
to end:     632784
free_ptr:   632576
Starting heap:
  PTR: 632512 --> 2
  PTR: 632520 --> 76544
  PTR: 632528 --> 2
  PTR: 632536 --> 73216
  PTR: 632544 --> 2
  PTR: 632552 --> 76800
  PTR: 632560 --> 2
  PTR: 632568 --> 74496
Scanning stack...
  PTR: 140199662451392
    OBJ PTR: 632513
    OBJ PTR: 632512 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632512 -> 632657
  PTR: 140199662451384
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451376
    no heap ptr of value: 36608 or 73216
  PTR: 140199662451368
    no heap ptr of value: 39340 or 78680
  PTR: 140199662451360
    no heap ptr of value: 70099831225752 or 140199662451504
  PTR: 140199662451352
    OBJ PTR: 632529
    OBJ PTR: 632528 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632528 -> 632673
  PTR: 140199662451344
    no heap ptr of value: 0 or 0
  PTR: 140199662451336
    no heap ptr of value: 38294 or 76588
  PTR: 140199662451328
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 140199662451320
    OBJ PTR: 632545
    OBJ PTR: 632544 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632544 -> 632689
  PTR: 140199662451312
    no heap ptr of value: 37248 or 74496
  PTR: 140199662451304
    no heap ptr of value: 38400 or 76800
  PTR: 140199662451296
    no heap ptr of value: 0 or 0
  PTR: 140199662451288
    no heap ptr of value: 36731 or 73462
  PTR: 140199662451280
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 140199662451272
    OBJ PTR: 632561
    OBJ PTR: 632560 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632560 -> 632705
  PTR: 140199662451264
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632656
  free_ptr: 632720
  PTR: 632656
    no heap ptr of value: 1 or 2
  PTR: 632664
    no heap ptr of value: 38272 or 76544
  PTR: 632672
    no heap ptr of value: 1 or 2
  PTR: 632680
    no heap ptr of value: 36608 or 73216
  PTR: 632688
    no heap ptr of value: 1 or 2
  PTR: 632696
    no heap ptr of value: 38400 or 76800
  PTR: 632704
    no heap ptr of value: 1 or 2
  PTR: 632712
    no heap ptr of value: 37248 or 74496
Resulting heap:
  PTR: 632656 --> 2
  PTR: 632664 --> 76544
  PTR: 632672 --> 2
  PTR: 632680 --> 73216
  PTR: 632688 --> 2
  PTR: 632696 --> 76800
  PTR: 632704 --> 2
  PTR: 632712 --> 74496
Reallocating spaces:
  requested words:      22
  current space words:  16
  new space words:      64
  to_space begin:       632512
  to_space end:         632640
  from_space begin:     632656
  from_space end:       632784
  free_ptr:             632720
from begin: 632656
from end:   632784
to begin:   632848
to end:     633360
free_ptr:   632720
Starting heap:
  PTR: 632656 --> 2
  PTR: 632664 --> 76544
  PTR: 632672 --> 2
  PTR: 632680 --> 73216
  PTR: 632688 --> 2
  PTR: 632696 --> 76800
  PTR: 632704 --> 2
  PTR: 632712 --> 74496
Scanning stack...
  PTR: 140199662451392
    OBJ PTR: 632657
    OBJ PTR: 632656 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632656 -> 632849
  PTR: 140199662451384
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451376
    no heap ptr of value: 36608 or 73216
  PTR: 140199662451368
    no heap ptr of value: 39340 or 78680
  PTR: 140199662451360
    no heap ptr of value: 70099831225752 or 140199662451504
  PTR: 140199662451352
    OBJ PTR: 632673
    OBJ PTR: 632672 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632672 -> 632865
  PTR: 140199662451344
    no heap ptr of value: 0 or 0
  PTR: 140199662451336
    no heap ptr of value: 38294 or 76588
  PTR: 140199662451328
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 140199662451320
    OBJ PTR: 632689
    OBJ PTR: 632688 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632688 -> 632881
  PTR: 140199662451312
    no heap ptr of value: 37248 or 74496
  PTR: 140199662451304
    no heap ptr of value: 38400 or 76800
  PTR: 140199662451296
    no heap ptr of value: 0 or 0
  PTR: 140199662451288
    no heap ptr of value: 36731 or 73462
  PTR: 140199662451280
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 140199662451272
    OBJ PTR: 632705
    OBJ PTR: 632704 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632704 -> 632897
  PTR: 140199662451264
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 632848
  free_ptr: 632912
  PTR: 632848
    no heap ptr of value: 1 or 2
  PTR: 632856
    no heap ptr of value: 38272 or 76544
  PTR: 632864
    no heap ptr of value: 1 or 2
  PTR: 632872
    no heap ptr of value: 36608 or 73216
  PTR: 632880
    no heap ptr of value: 1 or 2
  PTR: 632888
    no heap ptr of value: 38400 or 76800
  PTR: 632896
    no heap ptr of value: 1 or 2
  PTR: 632904
    no heap ptr of value: 37248 or 74496
Resulting heap:
  PTR: 632848 --> 2
  PTR: 632856 --> 76544
  PTR: 632864 --> 2
  PTR: 632872 --> 73216
  PTR: 632880 --> 2
  PTR: 632888 --> 76800
  PTR: 632896 --> 2
  PTR: 632904 --> 74496
––––––––––––––––––––––––––––––––
Original stack: 
[140199662451336]: 76588
[140199662451328]: 140199662451376
[140199662451320]: 632881
[140199662451312]: 74496
[140199662451304]: 76800
[140199662451296]: 0
Copied stack: 
[633032]: 0
[633040]: 76800
[633048]: 74496
[633056]: 632881
[633064]: 140199662451376
[633072]: 76588
Frame sizes:
[633080]: 48
CAPTURE DELIM: 140199662451344 140199662451296 73462 6 632912 2
RT_CAPTURE_DELIM END: 632912, 42, 2, 73462, 12
PRINT DELIMITED CONTINUATION
632912 21 1 73462 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[633032]: 0
[633040]: 76800
[633048]: 74496
[633056]: 632881
[633064]: 140199662451376
[633072]: 76588
Copied frames:
[633080]: 48
PRINT DELIMITED CONTINUATION END
5
PRINT DELIMITED CONTINUATION
632912 21 1 73462 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[633032]: 0
[633040]: 76800
[633048]: 74496
[633056]: 632881
[633064]: 140199662451376
[633072]: 76588
Copied frames:
[633080]: 48
PRINT DELIMITED CONTINUATION END
RT_CAPTURE_DELIM START

–––––––––– gc_collect ––––––––––
from begin: 632848
from end:   633360
to begin:   633376
to end:     633888
free_ptr:   633200
Starting heap:
  PTR: 632848 --> 2
  PTR: 632856 --> 76544
  PTR: 632864 --> 2
  PTR: 632872 --> 73216
  PTR: 632880 --> 2
  PTR: 632888 --> 76800
  PTR: 632896 --> 2
  PTR: 632904 --> 74496
  PTR: 632912 --> 42
  PTR: 632920 --> 2
  PTR: 632928 --> 73462
  PTR: 632936 --> 12
  PTR: 632944 --> 0
  PTR: 632952 --> 0
  PTR: 632960 --> 0
  PTR: 632968 --> 0
  PTR: 632976 --> 0
  PTR: 632984 --> 0
  PTR: 632992 --> 0
  PTR: 633000 --> 0
  PTR: 633008 --> 0
  PTR: 633016 --> 0
  PTR: 633024 --> 0
  PTR: 633032 --> 0
  PTR: 633040 --> 76800
  PTR: 633048 --> 74496
  PTR: 633056 --> 632881
  PTR: 633064 --> 140199662451376
  PTR: 633072 --> 76588
  PTR: 633080 --> 48
  PTR: 633088 --> 2
  PTR: 633096 --> 632913
  PTR: 633104 --> 4
  PTR: 633112 --> 77056
  PTR: 633120 --> 633089
  PTR: 633128 --> 2
  PTR: 633136 --> 73984
  PTR: 633144 --> 2
  PTR: 633152 --> 633105
  PTR: 633160 --> 4
  PTR: 633168 --> 73728
  PTR: 633176 --> 633145
  PTR: 633184 --> 2
  PTR: 633192 --> 76800
Scanning stack...
  PTR: 140199662451392
    OBJ PTR: 632849
    OBJ PTR: 632848 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632848 -> 633377
  PTR: 140199662451384
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451376
    no heap ptr of value: 36608 or 73216
  PTR: 140199662451368
    no heap ptr of value: 39340 or 78680
  PTR: 140199662451360
    no heap ptr of value: 70099831225752 or 140199662451504
  PTR: 140199662451352
    OBJ PTR: 632865
    OBJ PTR: 632864 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632864 -> 633393
  PTR: 140199662451344
    no heap ptr of value: 0 or 0
  PTR: 140199662451336
    no heap ptr of value: 38301 or 76602
  PTR: 140199662451328
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 140199662451320
    no heap ptr of value: 0 or 0
  PTR: 140199662451312
    no heap ptr of value: 38528 or 77056
  PTR: 140199662451304
    OBJ PTR: 632897
    OBJ PTR: 632896 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632896 -> 633409
  PTR: 140199662451296
    OBJ PTR: 633089
    OBJ PTR: 633088 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633088 -> 633425
  PTR: 140199662451288
    no heap ptr of value: 38805 or 77610
  PTR: 140199662451280
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 140199662451272
    OBJ PTR: 633105
    OBJ PTR: 633104 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633104 -> 633441
  PTR: 140199662451264
    no heap ptr of value: 36992 or 73984
  PTR: 140199662451256
    no heap ptr of value: 37313 or 74626
  PTR: 140199662451248
    no heap ptr of value: 70099831225648 or 140199662451296
  PTR: 140199662451240
    no heap ptr of value: 20 or 40
  PTR: 140199662451232
    OBJ PTR: 633161
    OBJ PTR: 633160 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633160 -> 633465
  PTR: 140199662451224
    no heap ptr of value: 38400 or 76800
  PTR: 140199662451216
    no heap ptr of value: 0 or 0
  PTR: 140199662451208
    no heap ptr of value: 37165 or 74330
  PTR: 140199662451200
    no heap ptr of value: 70099831225632 or 140199662451264
  PTR: 140199662451192
    OBJ PTR: 633161
    OBJ PTR: 633160 -> 633465
    heap ptr: object already copied
    copied to: 140199662451192; md: 633465
  PTR: 140199662451184
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 633376
  free_ptr: 633488
  PTR: 633376
    no heap ptr of value: 1 or 2
  PTR: 633384
    no heap ptr of value: 38272 or 76544
  PTR: 633392
    no heap ptr of value: 1 or 2
  PTR: 633400
    no heap ptr of value: 36608 or 73216
  PTR: 633408
    no heap ptr of value: 1 or 2
  PTR: 633416
    no heap ptr of value: 37248 or 74496
  PTR: 633424
    no heap ptr of value: 1 or 2
  PTR: 633432
    OBJ PTR: 632913
    OBJ PTR: 632912 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 632912 -> 633489
  PTR: 633440
    no heap ptr of value: 2 or 4
  PTR: 633448
    no heap ptr of value: 38528 or 77056
  PTR: 633456
    OBJ PTR: 633089
    OBJ PTR: 633088 -> 633425
    heap ptr: object already copied
    copied to: 633456; md: 633425
  PTR: 633464
    no heap ptr of value: 2 or 4
  PTR: 633472
    no heap ptr of value: 36864 or 73728
  PTR: 633480
    OBJ PTR: 633145
    OBJ PTR: 633144 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633144 -> 633665
  PTR: 633488
    no heap ptr of value: 21 or 42
  PTR: 633496
    no heap ptr of value: 1 or 2
  PTR: 633504
    no heap ptr of value: 36731 or 73462
  PTR: 633512
    no heap ptr of value: 6 or 12
  PTR: 633520
    no heap ptr of value: 0 or 0
  PTR: 633528
    no heap ptr of value: 0 or 0
  PTR: 633536
    no heap ptr of value: 0 or 0
  PTR: 633544
    no heap ptr of value: 0 or 0
  PTR: 633552
    no heap ptr of value: 0 or 0
  PTR: 633560
    no heap ptr of value: 0 or 0
  PTR: 633568
    no heap ptr of value: 0 or 0
  PTR: 633576
    no heap ptr of value: 0 or 0
  PTR: 633584
    no heap ptr of value: 0 or 0
  PTR: 633592
    no heap ptr of value: 0 or 0
  PTR: 633600
    no heap ptr of value: 0 or 0
  PTR: 633608
    no heap ptr of value: 0 or 0
  PTR: 633616
    no heap ptr of value: 38400 or 76800
  PTR: 633624
    no heap ptr of value: 37248 or 74496
  PTR: 633632
    OBJ PTR: 632881
    OBJ PTR: 632880 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 632880 -> 633681
  PTR: 633640
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 633648
    no heap ptr of value: 38294 or 76588
  PTR: 633656
    no heap ptr of value: 24 or 48
  PTR: 633664
    no heap ptr of value: 1 or 2
  PTR: 633672
    OBJ PTR: 633105
    OBJ PTR: 633104 -> 633441
    heap ptr: object already copied
    copied to: 633672; md: 633441
  PTR: 633680
    no heap ptr of value: 1 or 2
  PTR: 633688
    no heap ptr of value: 38400 or 76800
Resulting heap:
  PTR: 633376 --> 2
  PTR: 633384 --> 76544
  PTR: 633392 --> 2
  PTR: 633400 --> 73216
  PTR: 633408 --> 2
  PTR: 633416 --> 74496
  PTR: 633424 --> 2
  PTR: 633432 --> 633489
  PTR: 633440 --> 4
  PTR: 633448 --> 77056
  PTR: 633456 --> 633425
  PTR: 633464 --> 4
  PTR: 633472 --> 73728
  PTR: 633480 --> 633665
  PTR: 633488 --> 42
  PTR: 633496 --> 2
  PTR: 633504 --> 73462
  PTR: 633512 --> 12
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
  PTR: 633616 --> 76800
  PTR: 633624 --> 74496
  PTR: 633632 --> 633681
  PTR: 633640 --> 140199662451376
  PTR: 633648 --> 76588
  PTR: 633656 --> 48
  PTR: 633664 --> 2
  PTR: 633672 --> 633441
  PTR: 633680 --> 2
  PTR: 633688 --> 76800
Reallocating spaces:
  requested words:      34
  current space words:  64
  new space words:      128
  to_space begin:       632848
  to_space end:         633360
  from_space begin:     633376
  from_space end:       633888
  free_ptr:             633696
from begin: 633376
from end:   633888
to begin:   633904
to end:     634928
free_ptr:   633696
Starting heap:
  PTR: 633376 --> 2
  PTR: 633384 --> 76544
  PTR: 633392 --> 2
  PTR: 633400 --> 73216
  PTR: 633408 --> 2
  PTR: 633416 --> 74496
  PTR: 633424 --> 2
  PTR: 633432 --> 633489
  PTR: 633440 --> 4
  PTR: 633448 --> 77056
  PTR: 633456 --> 633425
  PTR: 633464 --> 4
  PTR: 633472 --> 73728
  PTR: 633480 --> 633665
  PTR: 633488 --> 42
  PTR: 633496 --> 2
  PTR: 633504 --> 73462
  PTR: 633512 --> 12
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
  PTR: 633616 --> 76800
  PTR: 633624 --> 74496
  PTR: 633632 --> 633681
  PTR: 633640 --> 140199662451376
  PTR: 633648 --> 76588
  PTR: 633656 --> 48
  PTR: 633664 --> 2
  PTR: 633672 --> 633441
  PTR: 633680 --> 2
  PTR: 633688 --> 76800
Scanning stack...
  PTR: 140199662451392
    OBJ PTR: 633377
    OBJ PTR: 633376 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633376 -> 633905
  PTR: 140199662451384
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451376
    no heap ptr of value: 36608 or 73216
  PTR: 140199662451368
    no heap ptr of value: 39340 or 78680
  PTR: 140199662451360
    no heap ptr of value: 70099831225752 or 140199662451504
  PTR: 140199662451352
    OBJ PTR: 633393
    OBJ PTR: 633392 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633392 -> 633921
  PTR: 140199662451344
    no heap ptr of value: 0 or 0
  PTR: 140199662451336
    no heap ptr of value: 38301 or 76602
  PTR: 140199662451328
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 140199662451320
    no heap ptr of value: 0 or 0
  PTR: 140199662451312
    no heap ptr of value: 38528 or 77056
  PTR: 140199662451304
    OBJ PTR: 633409
    OBJ PTR: 633408 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633408 -> 633937
  PTR: 140199662451296
    OBJ PTR: 633425
    OBJ PTR: 633424 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633424 -> 633953
  PTR: 140199662451288
    no heap ptr of value: 38805 or 77610
  PTR: 140199662451280
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 140199662451272
    OBJ PTR: 633441
    OBJ PTR: 633440 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633440 -> 633969
  PTR: 140199662451264
    no heap ptr of value: 36992 or 73984
  PTR: 140199662451256
    no heap ptr of value: 37313 or 74626
  PTR: 140199662451248
    no heap ptr of value: 70099831225648 or 140199662451296
  PTR: 140199662451240
    no heap ptr of value: 20 or 40
  PTR: 140199662451232
    OBJ PTR: 633465
    OBJ PTR: 633464 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633464 -> 633993
  PTR: 140199662451224
    no heap ptr of value: 38400 or 76800
  PTR: 140199662451216
    no heap ptr of value: 0 or 0
  PTR: 140199662451208
    no heap ptr of value: 37165 or 74330
  PTR: 140199662451200
    no heap ptr of value: 70099831225632 or 140199662451264
  PTR: 140199662451192
    OBJ PTR: 633465
    OBJ PTR: 633464 -> 633993
    heap ptr: object already copied
    copied to: 140199662451192; md: 633993
  PTR: 140199662451184
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 633904
  free_ptr: 634016
  PTR: 633904
    no heap ptr of value: 1 or 2
  PTR: 633912
    no heap ptr of value: 38272 or 76544
  PTR: 633920
    no heap ptr of value: 1 or 2
  PTR: 633928
    no heap ptr of value: 36608 or 73216
  PTR: 633936
    no heap ptr of value: 1 or 2
  PTR: 633944
    no heap ptr of value: 37248 or 74496
  PTR: 633952
    no heap ptr of value: 1 or 2
  PTR: 633960
    OBJ PTR: 633489
    OBJ PTR: 633488 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 633488 -> 634017
  PTR: 633968
    no heap ptr of value: 2 or 4
  PTR: 633976
    no heap ptr of value: 38528 or 77056
  PTR: 633984
    OBJ PTR: 633425
    OBJ PTR: 633424 -> 633953
    heap ptr: object already copied
    copied to: 633984; md: 633953
  PTR: 633992
    no heap ptr of value: 2 or 4
  PTR: 634000
    no heap ptr of value: 36864 or 73728
  PTR: 634008
    OBJ PTR: 633665
    OBJ PTR: 633664 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633664 -> 634193
  PTR: 634016
    no heap ptr of value: 21 or 42
  PTR: 634024
    no heap ptr of value: 1 or 2
  PTR: 634032
    no heap ptr of value: 36731 or 73462
  PTR: 634040
    no heap ptr of value: 6 or 12
  PTR: 634048
    no heap ptr of value: 0 or 0
  PTR: 634056
    no heap ptr of value: 0 or 0
  PTR: 634064
    no heap ptr of value: 0 or 0
  PTR: 634072
    no heap ptr of value: 0 or 0
  PTR: 634080
    no heap ptr of value: 0 or 0
  PTR: 634088
    no heap ptr of value: 0 or 0
  PTR: 634096
    no heap ptr of value: 0 or 0
  PTR: 634104
    no heap ptr of value: 0 or 0
  PTR: 634112
    no heap ptr of value: 0 or 0
  PTR: 634120
    no heap ptr of value: 0 or 0
  PTR: 634128
    no heap ptr of value: 0 or 0
  PTR: 634136
    no heap ptr of value: 0 or 0
  PTR: 634144
    no heap ptr of value: 38400 or 76800
  PTR: 634152
    no heap ptr of value: 37248 or 74496
  PTR: 634160
    OBJ PTR: 633681
    OBJ PTR: 633680 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633680 -> 634209
  PTR: 634168
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 634176
    no heap ptr of value: 38294 or 76588
  PTR: 634184
    no heap ptr of value: 24 or 48
  PTR: 634192
    no heap ptr of value: 1 or 2
  PTR: 634200
    OBJ PTR: 633441
    OBJ PTR: 633440 -> 633969
    heap ptr: object already copied
    copied to: 634200; md: 633969
  PTR: 634208
    no heap ptr of value: 1 or 2
  PTR: 634216
    no heap ptr of value: 38400 or 76800
Resulting heap:
  PTR: 633904 --> 2
  PTR: 633912 --> 76544
  PTR: 633920 --> 2
  PTR: 633928 --> 73216
  PTR: 633936 --> 2
  PTR: 633944 --> 74496
  PTR: 633952 --> 2
  PTR: 633960 --> 634017
  PTR: 633968 --> 4
  PTR: 633976 --> 77056
  PTR: 633984 --> 633953
  PTR: 633992 --> 4
  PTR: 634000 --> 73728
  PTR: 634008 --> 634193
  PTR: 634016 --> 42
  PTR: 634024 --> 2
  PTR: 634032 --> 73462
  PTR: 634040 --> 12
  PTR: 634048 --> 0
  PTR: 634056 --> 0
  PTR: 634064 --> 0
  PTR: 634072 --> 0
  PTR: 634080 --> 0
  PTR: 634088 --> 0
  PTR: 634096 --> 0
  PTR: 634104 --> 0
  PTR: 634112 --> 0
  PTR: 634120 --> 0
  PTR: 634128 --> 0
  PTR: 634136 --> 0
  PTR: 634144 --> 76800
  PTR: 634152 --> 74496
  PTR: 634160 --> 634209
  PTR: 634168 --> 140199662451376
  PTR: 634176 --> 76588
  PTR: 634184 --> 48
  PTR: 634192 --> 2
  PTR: 634200 --> 633969
  PTR: 634208 --> 2
  PTR: 634216 --> 76800
––––––––––––––––––––––––––––––––
Original stack: 
[140199662451336]: 76602
[140199662451328]: 140199662451376
[140199662451320]: 0
[140199662451312]: 77056
[140199662451304]: 633937
[140199662451296]: 633953
[140199662451288]: 77610
[140199662451280]: 140199662451344
[140199662451272]: 633969
[140199662451264]: 73984
[140199662451256]: 74626
[140199662451248]: 140199662451296
[140199662451240]: 40
[140199662451232]: 633993
[140199662451224]: 76800
[140199662451216]: 0
Copied stack: 
[634344]: 0
[634352]: 76800
[634360]: 633993
[634368]: 40
[634376]: 140199662451296
[634384]: 74626
[634392]: 73984
[634400]: 633969
[634408]: 140199662451344
[634416]: 77610
[634424]: 633953
[634432]: 633937
[634440]: 77056
[634448]: 0
[634456]: 140199662451376
[634464]: 76602
Frame sizes:
[634472]: 48
[634480]: 32
[634488]: 48
CAPTURE DELIM: 140199662451344 140199662451216 74330 16 634224 6
RT_CAPTURE_DELIM END: 634224, 66, 6, 74330, 32
PRINT DELIMITED CONTINUATION
634224 33 3 74330 16
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634344]: 0
[634352]: 76800
[634360]: 633993
[634368]: 40
[634376]: 140199662451296
[634384]: 74626
[634392]: 73984
[634400]: 633969
[634408]: 140199662451344
[634416]: 77610
[634424]: 633953
[634432]: 633937
[634440]: 77056
[634448]: 0
[634456]: 140199662451376
[634464]: 76602
Copied frames:
[634472]: 48
[634480]: 32
[634488]: 48
PRINT DELIMITED CONTINUATION END
5
PRINT DELIMITED CONTINUATION
634224 33 3 74330 16
s1: 633105
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634344]: 0
[634352]: 76800
[634360]: 633993
[634368]: 40
[634376]: 140199662451296
[634384]: 74626
[634392]: 73984
[634400]: 633969
[634408]: 140199662451344
[634416]: 77610
[634424]: 633953
[634432]: 633937
[634440]: 77056
[634448]: 0
[634456]: 140199662451376
[634464]: 76602
Copied frames:
[634472]: 48
[634480]: 32
[634488]: 48
PRINT DELIMITED CONTINUATION END
PRINT DELIMITED CONTINUATION
634016 21 1 73462 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634136]: 0
[634144]: 76800
[634152]: 74496
[634160]: 634209
[634168]: 140199662451376
[634176]: 76588
Copied frames:
[634184]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662451248 140199662451216 78084 635984
RT_POP_DELIM: 140199662451248 78084 632800 635984
PRINT DELIMITED CONTINUATION
634224 33 3 74330 16
s1: 633105
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634344]: 0
[634352]: 76800
[634360]: 633993
[634368]: 40
[634376]: 140199662451296
[634384]: 74626
[634392]: 73984
[634400]: 633969
[634408]: 140199662451344
[634416]: 77610
[634424]: 633953
[634432]: 633937
[634440]: 77056
[634448]: 0
[634456]: 140199662451376
[634464]: 76602
Copied frames:
[634472]: 48
[634480]: 32
[634488]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662451248 140199662451216 78084 635984
PRINT DELIMITED CONTINUATION
634016 21 1 73462 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634136]: 0
[634144]: 76800
[634152]: 74496
[634160]: 634209
[634168]: 140199662451376
[634176]: 76588
Copied frames:
[634184]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662451136 140199662451104 78084 636032
RT_POP_DELIM: 140199662451136 78084 635984 636032
RT_POP_DELIM: 140199662451248 78084 632800 635984
317256
38528
317248
634225
66
RT_PUSH_DELIM: 140199662451248 140199662451216 76602 635984
317256
317256
RT_CAPTURE_DELIM START
Original stack: 
[140199662451208]: 76588
[140199662451200]: 140199662451248
[140199662451192]: 10
[140199662451184]: 634673
[140199662451176]: 76800
[140199662451168]: 634513
Copied stack: 
[634824]: 634513
[634832]: 76800
[634840]: 634673
[634848]: 10
[634856]: 140199662451248
[634864]: 76588
Frame sizes:
[634872]: 48
CAPTURE DELIM: 140199662451216 140199662451168 76304 6 634704 2
RT_CAPTURE_DELIM END: 634704, 42, 2, 76304, 12
PRINT DELIMITED CONTINUATION
634704 21 1 76304 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634824]: 634513
[634832]: 76800
[634840]: 634673
[634848]: 10
[634856]: 140199662451248
[634864]: 76588
Copied frames:
[634872]: 48
PRINT DELIMITED CONTINUATION END
5
PRINT DELIMITED CONTINUATION
634704 21 1 76304 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[634824]: 634513
[634832]: 76800
[634840]: 634673
[634848]: 10
[634856]: 140199662451248
[634864]: 76588
Copied frames:
[634872]: 48
PRINT DELIMITED CONTINUATION END

–––––––––– gc_collect ––––––––––
from begin: 633904
from end:   634928
to begin:   634944
to end:     635968
free_ptr:   634920
Starting heap:
  PTR: 633904 --> 2
  PTR: 633912 --> 76544
  PTR: 633920 --> 2
  PTR: 633928 --> 73216
  PTR: 633936 --> 2
  PTR: 633944 --> 74496
  PTR: 633952 --> 2
  PTR: 633960 --> 634017
  PTR: 633968 --> 4
  PTR: 633976 --> 77056
  PTR: 633984 --> 633953
  PTR: 633992 --> 4
  PTR: 634000 --> 73728
  PTR: 634008 --> 634193
  PTR: 634016 --> 42
  PTR: 634024 --> 2
  PTR: 634032 --> 73462
  PTR: 634040 --> 12
  PTR: 634048 --> 0
  PTR: 634056 --> 0
  PTR: 634064 --> 0
  PTR: 634072 --> 0
  PTR: 634080 --> 0
  PTR: 634088 --> 0
  PTR: 634096 --> 0
  PTR: 634104 --> 0
  PTR: 634112 --> 0
  PTR: 634120 --> 0
  PTR: 634128 --> 0
  PTR: 634136 --> 0
  PTR: 634144 --> 76800
  PTR: 634152 --> 74496
  PTR: 634160 --> 634209
  PTR: 634168 --> 140199662451376
  PTR: 634176 --> 76588
  PTR: 634184 --> 48
  PTR: 634192 --> 2
  PTR: 634200 --> 633969
  PTR: 634208 --> 2
  PTR: 634216 --> 76800
  PTR: 634224 --> 66
  PTR: 634232 --> 6
  PTR: 634240 --> 74330
  PTR: 634248 --> 32
  PTR: 634256 --> 633105
  PTR: 634264 --> 0
  PTR: 634272 --> 0
  PTR: 634280 --> 0
  PTR: 634288 --> 0
  PTR: 634296 --> 0
  PTR: 634304 --> 0
  PTR: 634312 --> 0
  PTR: 634320 --> 0
  PTR: 634328 --> 0
  PTR: 634336 --> 0
  PTR: 634344 --> 0
  PTR: 634352 --> 76800
  PTR: 634360 --> 633993
  PTR: 634368 --> 40
  PTR: 634376 --> 140199662451296
  PTR: 634384 --> 74626
  PTR: 634392 --> 73984
  PTR: 634400 --> 633969
  PTR: 634408 --> 140199662451344
  PTR: 634416 --> 77610
  PTR: 634424 --> 633953
  PTR: 634432 --> 633937
  PTR: 634440 --> 77056
  PTR: 634448 --> 0
  PTR: 634456 --> 140199662451376
  PTR: 634464 --> 76602
  PTR: 634472 --> 48
  PTR: 634480 --> 32
  PTR: 634488 --> 48
  PTR: 634496 --> 2
  PTR: 634504 --> 634225
  PTR: 634512 --> 4
  PTR: 634520 --> 77056
  PTR: 634528 --> 634497
  PTR: 634536 --> 2
  PTR: 634544 --> 75008
  PTR: 634552 --> 2
  PTR: 634560 --> 634513
  PTR: 634568 --> 2
  PTR: 634576 --> 77824
  PTR: 634584 --> 2
  PTR: 634592 --> 77824
  PTR: 634600 --> 2
  PTR: 634608 --> 77824
  PTR: 634616 --> 4
  PTR: 634624 --> 74752
  PTR: 634632 --> 634553
  PTR: 634640 --> 2
  PTR: 634648 --> 76544
  PTR: 634656 --> 2
  PTR: 634664 --> 76032
  PTR: 634672 --> 2
  PTR: 634680 --> 75776
  PTR: 634688 --> 2
  PTR: 634696 --> 76800
  PTR: 634704 --> 42
  PTR: 634712 --> 2
  PTR: 634720 --> 76304
  PTR: 634728 --> 12
  PTR: 634736 --> 0
  PTR: 634744 --> 0
  PTR: 634752 --> 0
  PTR: 634760 --> 0
  PTR: 634768 --> 0
  PTR: 634776 --> 0
  PTR: 634784 --> 0
  PTR: 634792 --> 0
  PTR: 634800 --> 0
  PTR: 634808 --> 0
  PTR: 634816 --> 0
  PTR: 634824 --> 634513
  PTR: 634832 --> 76800
  PTR: 634840 --> 634673
  PTR: 634848 --> 10
  PTR: 634856 --> 140199662451248
  PTR: 634864 --> 76588
  PTR: 634872 --> 48
  PTR: 634880 --> 2
  PTR: 634888 --> 634705
  PTR: 634896 --> 4
  PTR: 634904 --> 77056
  PTR: 634912 --> 634881
Scanning stack...
  PTR: 140199662451392
    OBJ PTR: 633905
    OBJ PTR: 633904 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633904 -> 634945
  PTR: 140199662451384
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451376
    no heap ptr of value: 36608 or 73216
  PTR: 140199662451368
    no heap ptr of value: 39340 or 78680
  PTR: 140199662451360
    no heap ptr of value: 70099831225752 or 140199662451504
  PTR: 140199662451352
    OBJ PTR: 633921
    OBJ PTR: 633920 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633920 -> 634961
  PTR: 140199662451344
    no heap ptr of value: 0 or 0
  PTR: 140199662451336
    no heap ptr of value: 38301 or 76602
  PTR: 140199662451328
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 140199662451320
    OBJ PTR: 633105
    OBJ PTR: 633104 -> 633441
    heap ptr: object already copied
    copied to: 140199662451320; md: 633441
  PTR: 140199662451312
    no heap ptr of value: 38528 or 77056
  PTR: 140199662451304
    OBJ PTR: 633993
    OBJ PTR: 633992 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633992 -> 634977
  PTR: 140199662451296
    OBJ PTR: 634497
    OBJ PTR: 634496 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634496 -> 635001
  PTR: 140199662451288
    no heap ptr of value: 38805 or 77610
  PTR: 140199662451280
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 140199662451272
    no heap ptr of value: 15 or 30
  PTR: 140199662451264
    no heap ptr of value: 38272 or 76544
  PTR: 140199662451256
    OBJ PTR: 634617
    OBJ PTR: 634616 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 634616 -> 635017
  PTR: 140199662451248
    no heap ptr of value: 56 or 112
  PTR: 140199662451240
    no heap ptr of value: 37750 or 75500
  PTR: 140199662451232
    no heap ptr of value: 70099831225648 or 140199662451296
  PTR: 140199662451224
    OBJ PTR: 634617
    OBJ PTR: 634616 -> 635017
    heap ptr: object already copied
    copied to: 140199662451224; md: 635017
  PTR: 140199662451216
    no heap ptr of value: 0 or 0
  PTR: 140199662451208
    no heap ptr of value: 38301 or 76602
  PTR: 140199662451200
    no heap ptr of value: 70099831225624 or 140199662451248
  PTR: 140199662451192
    no heap ptr of value: 0 or 0
  PTR: 140199662451184
    no heap ptr of value: 38528 or 77056
  PTR: 140199662451176
    OBJ PTR: 634673
    OBJ PTR: 634672 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634672 -> 635041
  PTR: 140199662451168
    OBJ PTR: 634881
    OBJ PTR: 634880 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634880 -> 635057
  PTR: 140199662451160
    no heap ptr of value: 38805 or 77610
  PTR: 140199662451152
    no heap ptr of value: 70099831225608 or 140199662451216
  PTR: 140199662451144
    no heap ptr of value: 37898 or 75796
  PTR: 140199662451136
    no heap ptr of value: 70099831225584 or 140199662451168
  PTR: 140199662451128
    no heap ptr of value: 38912 or 77824
  PTR: 140199662451120
    OBJ PTR: 634881
    OBJ PTR: 634880 -> 635057
    heap ptr: object already copied
    copied to: 140199662451120; md: 635057
  PTR: 140199662451112
    no heap ptr of value: 10 or 20
  PTR: 140199662451104
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 634944
  free_ptr: 635072
  PTR: 634944
    no heap ptr of value: 1 or 2
  PTR: 634952
    no heap ptr of value: 38272 or 76544
  PTR: 634960
    no heap ptr of value: 1 or 2
  PTR: 634968
    no heap ptr of value: 36608 or 73216
  PTR: 634976
    no heap ptr of value: 2 or 4
  PTR: 634984
    no heap ptr of value: 36864 or 73728
  PTR: 634992
    OBJ PTR: 634193
    OBJ PTR: 634192 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634192 -> 635073
  PTR: 635000
    no heap ptr of value: 1 or 2
  PTR: 635008
    OBJ PTR: 634225
    OBJ PTR: 634224 -> 66
    heap ptr: copying object of 34 words...
    heap ptr: object 634224 -> 635089
  PTR: 635016
    no heap ptr of value: 2 or 4
  PTR: 635024
    no heap ptr of value: 37376 or 74752
  PTR: 635032
    OBJ PTR: 634553
    OBJ PTR: 634552 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634552 -> 635361
  PTR: 635040
    no heap ptr of value: 1 or 2
  PTR: 635048
    no heap ptr of value: 37888 or 75776
  PTR: 635056
    no heap ptr of value: 1 or 2
  PTR: 635064
    OBJ PTR: 634705
    OBJ PTR: 634704 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 634704 -> 635377
  PTR: 635072
    no heap ptr of value: 1 or 2
  PTR: 635080
    OBJ PTR: 633969
    OBJ PTR: 633968 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 633968 -> 635553
  PTR: 635088
    no heap ptr of value: 33 or 66
  PTR: 635096
    no heap ptr of value: 3 or 6
  PTR: 635104
    no heap ptr of value: 37165 or 74330
  PTR: 635112
    no heap ptr of value: 16 or 32
  PTR: 635120
    OBJ PTR: 633105
    OBJ PTR: 633104 -> 633441
    heap ptr: object already copied
    copied to: 635120; md: 633441
  PTR: 635128
    no heap ptr of value: 0 or 0
  PTR: 635136
    no heap ptr of value: 0 or 0
  PTR: 635144
    no heap ptr of value: 0 or 0
  PTR: 635152
    no heap ptr of value: 0 or 0
  PTR: 635160
    no heap ptr of value: 0 or 0
  PTR: 635168
    no heap ptr of value: 0 or 0
  PTR: 635176
    no heap ptr of value: 0 or 0
  PTR: 635184
    no heap ptr of value: 0 or 0
  PTR: 635192
    no heap ptr of value: 0 or 0
  PTR: 635200
    no heap ptr of value: 0 or 0
  PTR: 635208
    no heap ptr of value: 0 or 0
  PTR: 635216
    no heap ptr of value: 38400 or 76800
  PTR: 635224
    OBJ PTR: 633993
    OBJ PTR: 633992 -> 634977
    heap ptr: object already copied
    copied to: 635224; md: 634977
  PTR: 635232
    no heap ptr of value: 20 or 40
  PTR: 635240
    no heap ptr of value: 70099831225648 or 140199662451296
  PTR: 635248
    no heap ptr of value: 37313 or 74626
  PTR: 635256
    no heap ptr of value: 36992 or 73984
  PTR: 635264
    OBJ PTR: 633969
    OBJ PTR: 633968 -> 635553
    heap ptr: object already copied
    copied to: 635264; md: 635553
  PTR: 635272
    no heap ptr of value: 70099831225672 or 140199662451344
  PTR: 635280
    no heap ptr of value: 38805 or 77610
  PTR: 635288
    OBJ PTR: 633953
    OBJ PTR: 633952 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633952 -> 635577
  PTR: 635296
    OBJ PTR: 633937
    OBJ PTR: 633936 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 633936 -> 635593
  PTR: 635304
    no heap ptr of value: 38528 or 77056
  PTR: 635312
    no heap ptr of value: 0 or 0
  PTR: 635320
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 635328
    no heap ptr of value: 38301 or 76602
  PTR: 635336
    no heap ptr of value: 24 or 48
  PTR: 635344
    no heap ptr of value: 16 or 32
  PTR: 635352
    no heap ptr of value: 24 or 48
  PTR: 635360
    no heap ptr of value: 1 or 2
  PTR: 635368
    OBJ PTR: 634513
    OBJ PTR: 634512 -> 4
    heap ptr: copying object of 3 words...
    heap ptr: object 634512 -> 635609
  PTR: 635376
    no heap ptr of value: 21 or 42
  PTR: 635384
    no heap ptr of value: 1 or 2
  PTR: 635392
    no heap ptr of value: 38152 or 76304
  PTR: 635400
    no heap ptr of value: 6 or 12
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
    OBJ PTR: 634513
    OBJ PTR: 634512 -> 635609
    heap ptr: object already copied
    copied to: 635496; md: 635609
  PTR: 635504
    no heap ptr of value: 38400 or 76800
  PTR: 635512
    OBJ PTR: 634673
    OBJ PTR: 634672 -> 635041
    heap ptr: object already copied
    copied to: 635512; md: 635041
  PTR: 635520
    no heap ptr of value: 5 or 10
  PTR: 635528
    no heap ptr of value: 70099831225624 or 140199662451248
  PTR: 635536
    no heap ptr of value: 38294 or 76588
  PTR: 635544
    no heap ptr of value: 24 or 48
  PTR: 635552
    no heap ptr of value: 2 or 4
  PTR: 635560
    no heap ptr of value: 38528 or 77056
  PTR: 635568
    OBJ PTR: 633953
    OBJ PTR: 633952 -> 635577
    heap ptr: object already copied
    copied to: 635568; md: 635577
  PTR: 635576
    no heap ptr of value: 1 or 2
  PTR: 635584
    OBJ PTR: 634017
    OBJ PTR: 634016 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 634016 -> 635633
  PTR: 635592
    no heap ptr of value: 1 or 2
  PTR: 635600
    no heap ptr of value: 37248 or 74496
  PTR: 635608
    no heap ptr of value: 2 or 4
  PTR: 635616
    no heap ptr of value: 38528 or 77056
  PTR: 635624
    OBJ PTR: 634497
    OBJ PTR: 634496 -> 635001
    heap ptr: object already copied
    copied to: 635624; md: 635001
  PTR: 635632
    no heap ptr of value: 21 or 42
  PTR: 635640
    no heap ptr of value: 1 or 2
  PTR: 635648
    no heap ptr of value: 36731 or 73462
  PTR: 635656
    no heap ptr of value: 6 or 12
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
    no heap ptr of value: 38400 or 76800
  PTR: 635768
    no heap ptr of value: 37248 or 74496
  PTR: 635776
    OBJ PTR: 634209
    OBJ PTR: 634208 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 634208 -> 635809
  PTR: 635784
    no heap ptr of value: 70099831225688 or 140199662451376
  PTR: 635792
    no heap ptr of value: 38294 or 76588
  PTR: 635800
    no heap ptr of value: 24 or 48
  PTR: 635808
    no heap ptr of value: 1 or 2
  PTR: 635816
    no heap ptr of value: 38400 or 76800
Resulting heap:
  PTR: 634944 --> 2
  PTR: 634952 --> 76544
  PTR: 634960 --> 2
  PTR: 634968 --> 73216
  PTR: 634976 --> 4
  PTR: 634984 --> 73728
  PTR: 634992 --> 635073
  PTR: 635000 --> 2
  PTR: 635008 --> 635089
  PTR: 635016 --> 4
  PTR: 635024 --> 74752
  PTR: 635032 --> 635361
  PTR: 635040 --> 2
  PTR: 635048 --> 75776
  PTR: 635056 --> 2
  PTR: 635064 --> 635377
  PTR: 635072 --> 2
  PTR: 635080 --> 635553
  PTR: 635088 --> 66
  PTR: 635096 --> 6
  PTR: 635104 --> 74330
  PTR: 635112 --> 32
  PTR: 635120 --> 633441
  PTR: 635128 --> 0
  PTR: 635136 --> 0
  PTR: 635144 --> 0
  PTR: 635152 --> 0
  PTR: 635160 --> 0
  PTR: 635168 --> 0
  PTR: 635176 --> 0
  PTR: 635184 --> 0
  PTR: 635192 --> 0
  PTR: 635200 --> 0
  PTR: 635208 --> 0
  PTR: 635216 --> 76800
  PTR: 635224 --> 634977
  PTR: 635232 --> 40
  PTR: 635240 --> 140199662451296
  PTR: 635248 --> 74626
  PTR: 635256 --> 73984
  PTR: 635264 --> 635553
  PTR: 635272 --> 140199662451344
  PTR: 635280 --> 77610
  PTR: 635288 --> 635577
  PTR: 635296 --> 635593
  PTR: 635304 --> 77056
  PTR: 635312 --> 0
  PTR: 635320 --> 140199662451376
  PTR: 635328 --> 76602
  PTR: 635336 --> 48
  PTR: 635344 --> 32
  PTR: 635352 --> 48
  PTR: 635360 --> 2
  PTR: 635368 --> 635609
  PTR: 635376 --> 42
  PTR: 635384 --> 2
  PTR: 635392 --> 76304
  PTR: 635400 --> 12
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
  PTR: 635496 --> 635609
  PTR: 635504 --> 76800
  PTR: 635512 --> 635041
  PTR: 635520 --> 10
  PTR: 635528 --> 140199662451248
  PTR: 635536 --> 76588
  PTR: 635544 --> 48
  PTR: 635552 --> 4
  PTR: 635560 --> 77056
  PTR: 635568 --> 635577
  PTR: 635576 --> 2
  PTR: 635584 --> 635633
  PTR: 635592 --> 2
  PTR: 635600 --> 74496
  PTR: 635608 --> 4
  PTR: 635616 --> 77056
  PTR: 635624 --> 635001
  PTR: 635632 --> 42
  PTR: 635640 --> 2
  PTR: 635648 --> 73462
  PTR: 635656 --> 12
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
  PTR: 635760 --> 76800
  PTR: 635768 --> 74496
  PTR: 635776 --> 635809
  PTR: 635784 --> 140199662451376
  PTR: 635792 --> 76588
  PTR: 635800 --> 48
  PTR: 635808 --> 2
  PTR: 635816 --> 76800
––––––––––––––––––––––––––––––––
PRINT DELIMITED CONTINUATION
635376 21 1 76304 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[635496]: 635609
[635504]: 76800
[635512]: 635041
[635520]: 10
[635528]: 140199662451248
[635536]: 76588
Copied frames:
[635544]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662451152 140199662451120 78084 636032
15
635001
317804
PRINT DELIMITED CONTINUATION
635088 33 3 74330 16
s1: 633441
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[635208]: 0
[635216]: 76800
[635224]: 634977
[635232]: 40
[635240]: 140199662451296
[635248]: 74626
[635256]: 73984
[635264]: 635553
[635272]: 140199662451344
[635280]: 77610
[635288]: 635577
[635296]: 635593
[635304]: 77056
[635312]: 0
[635320]: 140199662451376
[635328]: 76602
Copied frames:
[635336]: 48
[635344]: 32
[635352]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662451072 140199662451040 78084 636080
PRINT DELIMITED CONTINUATION
635632 21 1 73462 6
s1: 0
s2: 0
s3: 0
s4: 0
s5: 0
s6: 0
s7: 0
s8: 0
s9: 0
s10: 0
s11: 0
Copied stack: 
[635752]: 0
[635760]: 76800
[635768]: 74496
[635776]: 635809
[635784]: 140199662451376
[635792]: 76588
Copied frames:
[635800]: 48
PRINT DELIMITED CONTINUATION END
RT_PUSH_DELIM: 140199662450960 140199662450928 78084 636128
RT_POP_DELIM: 140199662450960 78084 636080 636128
RT_POP_DELIM: 140199662451072 78084 636032 636080
71
RT_POP_DELIM: 140199662451152 78084 635984 636032
RT_POP_DELIM: 140199662451248 76602 632800 635984
RT_POP_DELIM: 140199662451376 76602 632464 632800
157


–––––––––– gc_init ––––––––––
Initial space size in words: 16
gc_fromspace_begin: 628416
gc_tospace_begin: 628560
rt_reset_context: 628368
––––––––––––––––––––––––––––––
RT_PUSH_DELIM: 140012870048432 140012870048400 73786 628704
RT_CAPTURE_DELIM START

–––––––––– gc_collect ––––––––––
from begin: 628416
from end:   628544
to begin:   628560
to end:     628688
free_ptr:   628496
Starting heap:
  PTR: 628416 --> 2
  PTR: 628424 --> 73728
  PTR: 628432 --> 2
  PTR: 628440 --> 72448
  PTR: 628448 --> 2
  PTR: 628456 --> 73216
  PTR: 628464 --> 2
  PTR: 628472 --> 73984
  PTR: 628480 --> 2
  PTR: 628488 --> 73216
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 628417
    OBJ PTR: 628416 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628416 -> 628561
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 628433
    OBJ PTR: 628432 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628432 -> 628577
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36886 or 73772
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048368
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048360
    OBJ PTR: 628465
    OBJ PTR: 628464 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628464 -> 628593
  PTR: 140012870048352
    no heap ptr of value: 10 or 20
  PTR: 140012870048344
    no heap ptr of value: 36399 or 72798
  PTR: 140012870048336
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048328
    OBJ PTR: 628481
    OBJ PTR: 628480 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628480 -> 628609
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 628560
  free_ptr: 628624
  PTR: 628560
    no heap ptr of value: 1 or 2
  PTR: 628568
    no heap ptr of value: 36864 or 73728
  PTR: 628576
    no heap ptr of value: 1 or 2
  PTR: 628584
    no heap ptr of value: 36224 or 72448
  PTR: 628592
    no heap ptr of value: 1 or 2
  PTR: 628600
    no heap ptr of value: 36992 or 73984
  PTR: 628608
    no heap ptr of value: 1 or 2
  PTR: 628616
    no heap ptr of value: 36608 or 73216
Resulting heap:
  PTR: 628560 --> 2
  PTR: 628568 --> 73728
  PTR: 628576 --> 2
  PTR: 628584 --> 72448
  PTR: 628592 --> 2
  PTR: 628600 --> 73984
  PTR: 628608 --> 2
  PTR: 628616 --> 73216
Reallocating spaces:
  requested words:      22
  current space words:  16
  new space words:      64
  to_space begin:       628416
  to_space end:         628544
  from_space begin:     628560
  from_space end:       628688
  free_ptr:             628624
from begin: 628560
from end:   628688
to begin:   628752
to end:     629264
free_ptr:   628624
Starting heap:
  PTR: 628560 --> 2
  PTR: 628568 --> 73728
  PTR: 628576 --> 2
  PTR: 628584 --> 72448
  PTR: 628592 --> 2
  PTR: 628600 --> 73984
  PTR: 628608 --> 2
  PTR: 628616 --> 73216
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 628561
    OBJ PTR: 628560 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628560 -> 628753
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 628577
    OBJ PTR: 628576 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628576 -> 628769
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36886 or 73772
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048368
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048360
    OBJ PTR: 628593
    OBJ PTR: 628592 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628592 -> 628785
  PTR: 140012870048352
    no heap ptr of value: 10 or 20
  PTR: 140012870048344
    no heap ptr of value: 36399 or 72798
  PTR: 140012870048336
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048328
    OBJ PTR: 628609
    OBJ PTR: 628608 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628608 -> 628801
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 628752
  free_ptr: 628816
  PTR: 628752
    no heap ptr of value: 1 or 2
  PTR: 628760
    no heap ptr of value: 36864 or 73728
  PTR: 628768
    no heap ptr of value: 1 or 2
  PTR: 628776
    no heap ptr of value: 36224 or 72448
  PTR: 628784
    no heap ptr of value: 1 or 2
  PTR: 628792
    no heap ptr of value: 36992 or 73984
  PTR: 628800
    no heap ptr of value: 1 or 2
  PTR: 628808
    no heap ptr of value: 36608 or 73216
Resulting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 2
  PTR: 628792 --> 73984
  PTR: 628800 --> 2
  PTR: 628808 --> 73216
––––––––––––––––––––––––––––––––
Original stack: 
[140012870048392]: 73772
[140012870048384]: 140012870048432
[140012870048376]: 73984
[140012870048368]: 73216
[140012870048360]: 628785
[140012870048352]: 20
Copied stack: 
[628936]: 20
[628944]: 628785
[628952]: 73216
[628960]: 73984
[628968]: 140012870048432
[628976]: 73772
Frame sizes:
[628984]: 48
CAPTURE DELIM: 140012870048400 140012870048352 72798 6 628816 2
RT_CAPTURE_DELIM END: 628816, 42, 2, 72798, 12
RT_PUSH_DELIM: 140012870048320 140012870048288 74676 629808
INVOKE_DELIM_CONT START
74676 628816 2 140012870048288 140012870048320 140012870048240 140012870048288
2 72798 48
STACK RESTORED
INVOKE_DELIM_CONT END
RT_CAPTURE_DELIM START
Original stack: 
[140012870048280]: 74676
[140012870048272]: 140012870048320
[140012870048264]: 629049
[140012870048256]: 73216
[140012870048248]: 73984
[140012870048240]: 12
Copied stack: 
[629200]: 12
[629208]: 73984
[629216]: 73216
[629224]: 629049
[629232]: 140012870048320
[629240]: 74676
Frame sizes:
[629248]: 48
CAPTURE DELIM: 140012870048288 140012870048240 73042 6 629080 2
RT_CAPTURE_DELIM END: 629080, 42, 2, 73042, 12

–––––––––– gc_collect ––––––––––
from begin: 628752
from end:   629264
to begin:   629280
to end:     629792
free_ptr:   629256
Starting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 2
  PTR: 628792 --> 73984
  PTR: 628800 --> 2
  PTR: 628808 --> 73216
  PTR: 628816 --> 42
  PTR: 628824 --> 2
  PTR: 628832 --> 72798
  PTR: 628840 --> 12
  PTR: 628848 --> 0
  PTR: 628856 --> 0
  PTR: 628864 --> 0
  PTR: 628872 --> 0
  PTR: 628880 --> 0
  PTR: 628888 --> 0
  PTR: 628896 --> 0
  PTR: 628904 --> 0
  PTR: 628912 --> 0
  PTR: 628920 --> 0
  PTR: 628928 --> 0
  PTR: 628936 --> 0
  PTR: 628944 --> 628785
  PTR: 628952 --> 73216
  PTR: 628960 --> 73984
  PTR: 628968 --> 140012870048432
  PTR: 628976 --> 73772
  PTR: 628984 --> 48
  PTR: 628992 --> 2
  PTR: 629000 --> 74496
  PTR: 629008 --> 8
  PTR: 629016 --> 140012870048240
  PTR: 629024 --> 140012870048288
  PTR: 629032 --> 72798
  PTR: 629040 --> 2
  PTR: 629048 --> 2
  PTR: 629056 --> 73984
  PTR: 629064 --> 2
  PTR: 629072 --> 73216
  PTR: 629080 --> 42
  PTR: 629088 --> 2
  PTR: 629096 --> 73042
  PTR: 629104 --> 12
  PTR: 629112 --> 0
  PTR: 629120 --> 0
  PTR: 629128 --> 0
  PTR: 629136 --> 0
  PTR: 629144 --> 0
  PTR: 629152 --> 0
  PTR: 629160 --> 0
  PTR: 629168 --> 0
  PTR: 629176 --> 0
  PTR: 629184 --> 0
  PTR: 629192 --> 0
  PTR: 629200 --> 0
  PTR: 629208 --> 73984
  PTR: 629216 --> 73216
  PTR: 629224 --> 629049
  PTR: 629232 --> 140012870048320
  PTR: 629240 --> 74676
  PTR: 629248 --> 48
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 628753
    OBJ PTR: 628752 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628752 -> 629281
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 628769
    OBJ PTR: 628768 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628768 -> 629297
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36893 or 73786
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 0 or 0
  PTR: 140012870048368
    no heap ptr of value: 0 or 0
  PTR: 140012870048360
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048352
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048344
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048336
    OBJ PTR: 628817
    OBJ PTR: 628816 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 628816 -> 629313
  PTR: 140012870048328
    no heap ptr of value: 0 or 0
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
  PTR: 140012870048312
    no heap ptr of value: 36679 or 73358
  PTR: 140012870048304
    no heap ptr of value: 70006435024184 or 140012870048368
  PTR: 140012870048296
    no heap ptr of value: 0 or 0
  PTR: 140012870048288
    no heap ptr of value: 0 or 0
  PTR: 140012870048280
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048272
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 140012870048264
    no heap ptr of value: 0 or 0
  PTR: 140012870048256
    no heap ptr of value: 0 or 0
  PTR: 140012870048248
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048240
    no heap ptr of value: 70006435024144 or 140012870048288
  PTR: 140012870048232
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048224
    OBJ PTR: 629081
    OBJ PTR: 629080 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 629080 -> 629489
  PTR: 140012870048216
    no heap ptr of value: 0 or 0
  PTR: 140012870048208
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 629280
  free_ptr: 629664
  PTR: 629280
    no heap ptr of value: 1 or 2
  PTR: 629288
    no heap ptr of value: 36864 or 73728
  PTR: 629296
    no heap ptr of value: 1 or 2
  PTR: 629304
    no heap ptr of value: 36224 or 72448
  PTR: 629312
    no heap ptr of value: 21 or 42
  PTR: 629320
    no heap ptr of value: 1 or 2
  PTR: 629328
    no heap ptr of value: 36399 or 72798
  PTR: 629336
    no heap ptr of value: 6 or 12
  PTR: 629344
    no heap ptr of value: 0 or 0
  PTR: 629352
    no heap ptr of value: 0 or 0
  PTR: 629360
    no heap ptr of value: 0 or 0
  PTR: 629368
    no heap ptr of value: 0 or 0
  PTR: 629376
    no heap ptr of value: 0 or 0
  PTR: 629384
    no heap ptr of value: 0 or 0
  PTR: 629392
    no heap ptr of value: 0 or 0
  PTR: 629400
    no heap ptr of value: 0 or 0
  PTR: 629408
    no heap ptr of value: 0 or 0
  PTR: 629416
    no heap ptr of value: 0 or 0
  PTR: 629424
    no heap ptr of value: 0 or 0
  PTR: 629432
    no heap ptr of value: 0 or 0
  PTR: 629440
    OBJ PTR: 628785
    OBJ PTR: 628784 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628784 -> 629665
  PTR: 629448
    no heap ptr of value: 36608 or 73216
  PTR: 629456
    no heap ptr of value: 36992 or 73984
  PTR: 629464
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 629472
    no heap ptr of value: 36886 or 73772
  PTR: 629480
    no heap ptr of value: 24 or 48
  PTR: 629488
    no heap ptr of value: 21 or 42
  PTR: 629496
    no heap ptr of value: 1 or 2
  PTR: 629504
    no heap ptr of value: 36521 or 73042
  PTR: 629512
    no heap ptr of value: 6 or 12
  PTR: 629520
    no heap ptr of value: 0 or 0
  PTR: 629528
    no heap ptr of value: 0 or 0
  PTR: 629536
    no heap ptr of value: 0 or 0
  PTR: 629544
    no heap ptr of value: 0 or 0
  PTR: 629552
    no heap ptr of value: 0 or 0
  PTR: 629560
    no heap ptr of value: 0 or 0
  PTR: 629568
    no heap ptr of value: 0 or 0
  PTR: 629576
    no heap ptr of value: 0 or 0
  PTR: 629584
    no heap ptr of value: 0 or 0
  PTR: 629592
    no heap ptr of value: 0 or 0
  PTR: 629600
    no heap ptr of value: 0 or 0
  PTR: 629608
    no heap ptr of value: 0 or 0
  PTR: 629616
    no heap ptr of value: 36992 or 73984
  PTR: 629624
    no heap ptr of value: 36608 or 73216
  PTR: 629632
    OBJ PTR: 629049
    OBJ PTR: 629048 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629048 -> 629681
  PTR: 629640
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 629648
    no heap ptr of value: 37338 or 74676
  PTR: 629656
    no heap ptr of value: 24 or 48
  PTR: 629664
    no heap ptr of value: 1 or 2
  PTR: 629672
    no heap ptr of value: 36992 or 73984
  PTR: 629680
    no heap ptr of value: 1 or 2
  PTR: 629688
    no heap ptr of value: 36992 or 73984
Resulting heap:
  PTR: 629280 --> 2
  PTR: 629288 --> 73728
  PTR: 629296 --> 2
  PTR: 629304 --> 72448
  PTR: 629312 --> 42
  PTR: 629320 --> 2
  PTR: 629328 --> 72798
  PTR: 629336 --> 12
  PTR: 629344 --> 0
  PTR: 629352 --> 0
  PTR: 629360 --> 0
  PTR: 629368 --> 0
  PTR: 629376 --> 0
  PTR: 629384 --> 0
  PTR: 629392 --> 0
  PTR: 629400 --> 0
  PTR: 629408 --> 0
  PTR: 629416 --> 0
  PTR: 629424 --> 0
  PTR: 629432 --> 0
  PTR: 629440 --> 629665
  PTR: 629448 --> 73216
  PTR: 629456 --> 73984
  PTR: 629464 --> 140012870048432
  PTR: 629472 --> 73772
  PTR: 629480 --> 48
  PTR: 629488 --> 42
  PTR: 629496 --> 2
  PTR: 629504 --> 73042
  PTR: 629512 --> 12
  PTR: 629520 --> 0
  PTR: 629528 --> 0
  PTR: 629536 --> 0
  PTR: 629544 --> 0
  PTR: 629552 --> 0
  PTR: 629560 --> 0
  PTR: 629568 --> 0
  PTR: 629576 --> 0
  PTR: 629584 --> 0
  PTR: 629592 --> 0
  PTR: 629600 --> 0
  PTR: 629608 --> 0
  PTR: 629616 --> 73984
  PTR: 629624 --> 73216
  PTR: 629632 --> 629681
  PTR: 629640 --> 140012870048320
  PTR: 629648 --> 74676
  PTR: 629656 --> 48
  PTR: 629664 --> 2
  PTR: 629672 --> 73984
  PTR: 629680 --> 2
  PTR: 629688 --> 73984
––––––––––––––––––––––––––––––––
RT_PUSH_DELIM: 140012870048208 140012870048176 74676 629856
INVOKE_DELIM_CONT START
74676 629488 2 140012870048176 140012870048208 140012870048128 140012870048176
2 73042 48
STACK RESTORED
INVOKE_DELIM_CONT END
RT_POP_DELIM: 140012870048208 74676 629808 629856
RT_PUSH_DELIM: 140012870048208 140012870048176 74676 629856
INVOKE_DELIM_CONT START
74676 629488 10 140012870048176 140012870048208 140012870048128 140012870048176
2 73042 48
STACK RESTORED

–––––––––– gc_collect ––––––––––
from begin: 629280
from end:   629792
to begin:   628752
to end:     629264
free_ptr:   629768
Starting heap:
  PTR: 629280 --> 2
  PTR: 629288 --> 73728
  PTR: 629296 --> 2
  PTR: 629304 --> 72448
  PTR: 629312 --> 42
  PTR: 629320 --> 2
  PTR: 629328 --> 72798
  PTR: 629336 --> 12
  PTR: 629344 --> 0
  PTR: 629352 --> 0
  PTR: 629360 --> 0
  PTR: 629368 --> 0
  PTR: 629376 --> 0
  PTR: 629384 --> 0
  PTR: 629392 --> 0
  PTR: 629400 --> 0
  PTR: 629408 --> 0
  PTR: 629416 --> 0
  PTR: 629424 --> 0
  PTR: 629432 --> 0
  PTR: 629440 --> 629665
  PTR: 629448 --> 73216
  PTR: 629456 --> 73984
  PTR: 629464 --> 140012870048432
  PTR: 629472 --> 73772
  PTR: 629480 --> 48
  PTR: 629488 --> 42
  PTR: 629496 --> 2
  PTR: 629504 --> 73042
  PTR: 629512 --> 12
  PTR: 629520 --> 0
  PTR: 629528 --> 0
  PTR: 629536 --> 0
  PTR: 629544 --> 0
  PTR: 629552 --> 0
  PTR: 629560 --> 0
  PTR: 629568 --> 0
  PTR: 629576 --> 0
  PTR: 629584 --> 0
  PTR: 629592 --> 0
  PTR: 629600 --> 0
  PTR: 629608 --> 0
  PTR: 629616 --> 73984
  PTR: 629624 --> 73216
  PTR: 629632 --> 629681
  PTR: 629640 --> 140012870048320
  PTR: 629648 --> 74676
  PTR: 629656 --> 48
  PTR: 629664 --> 2
  PTR: 629672 --> 73984
  PTR: 629680 --> 2
  PTR: 629688 --> 73984
  PTR: 629696 --> 2
  PTR: 629704 --> 74496
  PTR: 629712 --> 8
  PTR: 629720 --> 140012870048128
  PTR: 629728 --> 140012870048176
  PTR: 629736 --> 73042
  PTR: 629744 --> 2
  PTR: 629752 --> 2
  PTR: 629760 --> 74496
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 629281
    OBJ PTR: 629280 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629280 -> 628753
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 629297
    OBJ PTR: 629296 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629296 -> 628769
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36893 or 73786
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 0 or 0
  PTR: 140012870048368
    no heap ptr of value: 0 or 0
  PTR: 140012870048360
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048352
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048344
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048336
    OBJ PTR: 629313
    OBJ PTR: 629312 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 629312 -> 628785
  PTR: 140012870048328
    no heap ptr of value: 0 or 0
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
  PTR: 140012870048312
    no heap ptr of value: 36679 or 73358
  PTR: 140012870048304
    no heap ptr of value: 70006435024184 or 140012870048368
  PTR: 140012870048296
    no heap ptr of value: 0 or 0
  PTR: 140012870048288
    no heap ptr of value: 0 or 0
  PTR: 140012870048280
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048272
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 140012870048264
    no heap ptr of value: 0 or 0
  PTR: 140012870048256
    no heap ptr of value: 0 or 0
  PTR: 140012870048248
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048240
    no heap ptr of value: 70006435024144 or 140012870048288
  PTR: 140012870048232
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048224
    OBJ PTR: 629489
    OBJ PTR: 629488 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 629488 -> 628961
  PTR: 140012870048216
    no heap ptr of value: 31 or 62
  PTR: 140012870048208
    no heap ptr of value: 0 or 0
  PTR: 140012870048200
    no heap ptr of value: 36742 or 73484
  PTR: 140012870048192
    no heap ptr of value: 70006435024128 or 140012870048256
  PTR: 140012870048184
    no heap ptr of value: 0 or 0
  PTR: 140012870048176
    no heap ptr of value: 0 or 0
  PTR: 140012870048168
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048160
    no heap ptr of value: 70006435024104 or 140012870048208
  PTR: 140012870048152
    OBJ PTR: 629681
    OBJ PTR: 629680 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629680 -> 629137
  PTR: 140012870048144
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048136
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048128
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 628752
  free_ptr: 629152
  PTR: 628752
    no heap ptr of value: 1 or 2
  PTR: 628760
    no heap ptr of value: 36864 or 73728
  PTR: 628768
    no heap ptr of value: 1 or 2
  PTR: 628776
    no heap ptr of value: 36224 or 72448
  PTR: 628784
    no heap ptr of value: 21 or 42
  PTR: 628792
    no heap ptr of value: 1 or 2
  PTR: 628800
    no heap ptr of value: 36399 or 72798
  PTR: 628808
    no heap ptr of value: 6 or 12
  PTR: 628816
    no heap ptr of value: 0 or 0
  PTR: 628824
    no heap ptr of value: 0 or 0
  PTR: 628832
    no heap ptr of value: 0 or 0
  PTR: 628840
    no heap ptr of value: 0 or 0
  PTR: 628848
    no heap ptr of value: 0 or 0
  PTR: 628856
    no heap ptr of value: 0 or 0
  PTR: 628864
    no heap ptr of value: 0 or 0
  PTR: 628872
    no heap ptr of value: 0 or 0
  PTR: 628880
    no heap ptr of value: 0 or 0
  PTR: 628888
    no heap ptr of value: 0 or 0
  PTR: 628896
    no heap ptr of value: 0 or 0
  PTR: 628904
    no heap ptr of value: 0 or 0
  PTR: 628912
    OBJ PTR: 629665
    OBJ PTR: 629664 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629664 -> 629153
  PTR: 628920
    no heap ptr of value: 36608 or 73216
  PTR: 628928
    no heap ptr of value: 36992 or 73984
  PTR: 628936
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 628944
    no heap ptr of value: 36886 or 73772
  PTR: 628952
    no heap ptr of value: 24 or 48
  PTR: 628960
    no heap ptr of value: 21 or 42
  PTR: 628968
    no heap ptr of value: 1 or 2
  PTR: 628976
    no heap ptr of value: 36521 or 73042
  PTR: 628984
    no heap ptr of value: 6 or 12
  PTR: 628992
    no heap ptr of value: 0 or 0
  PTR: 629000
    no heap ptr of value: 0 or 0
  PTR: 629008
    no heap ptr of value: 0 or 0
  PTR: 629016
    no heap ptr of value: 0 or 0
  PTR: 629024
    no heap ptr of value: 0 or 0
  PTR: 629032
    no heap ptr of value: 0 or 0
  PTR: 629040
    no heap ptr of value: 0 or 0
  PTR: 629048
    no heap ptr of value: 0 or 0
  PTR: 629056
    no heap ptr of value: 0 or 0
  PTR: 629064
    no heap ptr of value: 0 or 0
  PTR: 629072
    no heap ptr of value: 0 or 0
  PTR: 629080
    no heap ptr of value: 0 or 0
  PTR: 629088
    no heap ptr of value: 36992 or 73984
  PTR: 629096
    no heap ptr of value: 36608 or 73216
  PTR: 629104
    OBJ PTR: 629681
    OBJ PTR: 629680 -> 629137
    heap ptr: object already copied
    copied to: 629104; md: 629137
  PTR: 629112
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 629120
    no heap ptr of value: 37338 or 74676
  PTR: 629128
    no heap ptr of value: 24 or 48
  PTR: 629136
    no heap ptr of value: 1 or 2
  PTR: 629144
    no heap ptr of value: 36992 or 73984
  PTR: 629152
    no heap ptr of value: 1 or 2
  PTR: 629160
    no heap ptr of value: 36992 or 73984
Resulting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 42
  PTR: 628792 --> 2
  PTR: 628800 --> 72798
  PTR: 628808 --> 12
  PTR: 628816 --> 0
  PTR: 628824 --> 0
  PTR: 628832 --> 0
  PTR: 628840 --> 0
  PTR: 628848 --> 0
  PTR: 628856 --> 0
  PTR: 628864 --> 0
  PTR: 628872 --> 0
  PTR: 628880 --> 0
  PTR: 628888 --> 0
  PTR: 628896 --> 0
  PTR: 628904 --> 0
  PTR: 628912 --> 629153
  PTR: 628920 --> 73216
  PTR: 628928 --> 73984
  PTR: 628936 --> 140012870048432
  PTR: 628944 --> 73772
  PTR: 628952 --> 48
  PTR: 628960 --> 42
  PTR: 628968 --> 2
  PTR: 628976 --> 73042
  PTR: 628984 --> 12
  PTR: 628992 --> 0
  PTR: 629000 --> 0
  PTR: 629008 --> 0
  PTR: 629016 --> 0
  PTR: 629024 --> 0
  PTR: 629032 --> 0
  PTR: 629040 --> 0
  PTR: 629048 --> 0
  PTR: 629056 --> 0
  PTR: 629064 --> 0
  PTR: 629072 --> 0
  PTR: 629080 --> 0
  PTR: 629088 --> 73984
  PTR: 629096 --> 73216
  PTR: 629104 --> 629137
  PTR: 629112 --> 140012870048320
  PTR: 629120 --> 74676
  PTR: 629128 --> 48
  PTR: 629136 --> 2
  PTR: 629144 --> 73984
  PTR: 629152 --> 2
  PTR: 629160 --> 73984
––––––––––––––––––––––––––––––––
INVOKE_DELIM_CONT END
RT_POP_DELIM: 140012870048208 74676 629808 629856
RT_POP_DELIM: 140012870048320 74676 628704 629808
RT_PUSH_DELIM: 140012870048320 140012870048288 74676 629808
INVOKE_DELIM_CONT START
74676 628784 10 140012870048288 140012870048320 140012870048240 140012870048288
2 72798 48
STACK RESTORED

–––––––––– gc_collect ––––––––––
from begin: 628752
from end:   629264
to begin:   629280
to end:     629792
free_ptr:   629224
Starting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 42
  PTR: 628792 --> 2
  PTR: 628800 --> 72798
  PTR: 628808 --> 12
  PTR: 628816 --> 0
  PTR: 628824 --> 0
  PTR: 628832 --> 0
  PTR: 628840 --> 0
  PTR: 628848 --> 0
  PTR: 628856 --> 0
  PTR: 628864 --> 0
  PTR: 628872 --> 0
  PTR: 628880 --> 0
  PTR: 628888 --> 0
  PTR: 628896 --> 0
  PTR: 628904 --> 0
  PTR: 628912 --> 629153
  PTR: 628920 --> 73216
  PTR: 628928 --> 73984
  PTR: 628936 --> 140012870048432
  PTR: 628944 --> 73772
  PTR: 628952 --> 48
  PTR: 628960 --> 42
  PTR: 628968 --> 2
  PTR: 628976 --> 73042
  PTR: 628984 --> 12
  PTR: 628992 --> 0
  PTR: 629000 --> 0
  PTR: 629008 --> 0
  PTR: 629016 --> 0
  PTR: 629024 --> 0
  PTR: 629032 --> 0
  PTR: 629040 --> 0
  PTR: 629048 --> 0
  PTR: 629056 --> 0
  PTR: 629064 --> 0
  PTR: 629072 --> 0
  PTR: 629080 --> 0
  PTR: 629088 --> 73984
  PTR: 629096 --> 73216
  PTR: 629104 --> 629137
  PTR: 629112 --> 140012870048320
  PTR: 629120 --> 74676
  PTR: 629128 --> 48
  PTR: 629136 --> 2
  PTR: 629144 --> 73984
  PTR: 629152 --> 2
  PTR: 629160 --> 73984
  PTR: 629168 --> 8
  PTR: 629176 --> 140012870048128
  PTR: 629184 --> 140012870048176
  PTR: 629192 --> 73042
  PTR: 629200 --> 10
  PTR: 629208 --> 2
  PTR: 629216 --> 74496
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 628753
    OBJ PTR: 628752 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628752 -> 629281
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 628769
    OBJ PTR: 628768 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628768 -> 629297
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36893 or 73786
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 0 or 0
  PTR: 140012870048368
    no heap ptr of value: 0 or 0
  PTR: 140012870048360
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048352
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048344
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048336
    OBJ PTR: 628785
    OBJ PTR: 628784 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 628784 -> 629313
  PTR: 140012870048328
    no heap ptr of value: 96 or 192
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
  PTR: 140012870048312
    no heap ptr of value: 36742 or 73484
  PTR: 140012870048304
    no heap ptr of value: 70006435024184 or 140012870048368
  PTR: 140012870048296
    no heap ptr of value: 0 or 0
  PTR: 140012870048288
    no heap ptr of value: 0 or 0
  PTR: 140012870048280
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048272
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 140012870048264
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048256
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048248
    OBJ PTR: 629153
    OBJ PTR: 629152 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629152 -> 629489
  PTR: 140012870048240
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 629280
  free_ptr: 629504
  PTR: 629280
    no heap ptr of value: 1 or 2
  PTR: 629288
    no heap ptr of value: 36864 or 73728
  PTR: 629296
    no heap ptr of value: 1 or 2
  PTR: 629304
    no heap ptr of value: 36224 or 72448
  PTR: 629312
    no heap ptr of value: 21 or 42
  PTR: 629320
    no heap ptr of value: 1 or 2
  PTR: 629328
    no heap ptr of value: 36399 or 72798
  PTR: 629336
    no heap ptr of value: 6 or 12
  PTR: 629344
    no heap ptr of value: 0 or 0
  PTR: 629352
    no heap ptr of value: 0 or 0
  PTR: 629360
    no heap ptr of value: 0 or 0
  PTR: 629368
    no heap ptr of value: 0 or 0
  PTR: 629376
    no heap ptr of value: 0 or 0
  PTR: 629384
    no heap ptr of value: 0 or 0
  PTR: 629392
    no heap ptr of value: 0 or 0
  PTR: 629400
    no heap ptr of value: 0 or 0
  PTR: 629408
    no heap ptr of value: 0 or 0
  PTR: 629416
    no heap ptr of value: 0 or 0
  PTR: 629424
    no heap ptr of value: 0 or 0
  PTR: 629432
    no heap ptr of value: 0 or 0
  PTR: 629440
    OBJ PTR: 629153
    OBJ PTR: 629152 -> 629489
    heap ptr: object already copied
    copied to: 629440; md: 629489
  PTR: 629448
    no heap ptr of value: 36608 or 73216
  PTR: 629456
    no heap ptr of value: 36992 or 73984
  PTR: 629464
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 629472
    no heap ptr of value: 36886 or 73772
  PTR: 629480
    no heap ptr of value: 24 or 48
  PTR: 629488
    no heap ptr of value: 1 or 2
  PTR: 629496
    no heap ptr of value: 36992 or 73984
Resulting heap:
  PTR: 629280 --> 2
  PTR: 629288 --> 73728
  PTR: 629296 --> 2
  PTR: 629304 --> 72448
  PTR: 629312 --> 42
  PTR: 629320 --> 2
  PTR: 629328 --> 72798
  PTR: 629336 --> 12
  PTR: 629344 --> 0
  PTR: 629352 --> 0
  PTR: 629360 --> 0
  PTR: 629368 --> 0
  PTR: 629376 --> 0
  PTR: 629384 --> 0
  PTR: 629392 --> 0
  PTR: 629400 --> 0
  PTR: 629408 --> 0
  PTR: 629416 --> 0
  PTR: 629424 --> 0
  PTR: 629432 --> 0
  PTR: 629440 --> 629489
  PTR: 629448 --> 73216
  PTR: 629456 --> 73984
  PTR: 629464 --> 140012870048432
  PTR: 629472 --> 73772
  PTR: 629480 --> 48
  PTR: 629488 --> 2
  PTR: 629496 --> 73984
––––––––––––––––––––––––––––––––
INVOKE_DELIM_CONT END
RT_CAPTURE_DELIM START
Original stack: 
[140012870048280]: 74676
[140012870048272]: 140012870048320
[140012870048264]: 629545
[140012870048256]: 73216
[140012870048248]: 73984
[140012870048240]: 20
Copied stack: 
[629696]: 20
[629704]: 73984
[629712]: 73216
[629720]: 629545
[629728]: 140012870048320
[629736]: 74676
Frame sizes:
[629744]: 48
CAPTURE DELIM: 140012870048288 140012870048240 73042 6 629576 2
RT_CAPTURE_DELIM END: 629576, 42, 2, 73042, 12
RT_PUSH_DELIM: 140012870048208 140012870048176 74676 629856
INVOKE_DELIM_CONT START
74676 629576 2 140012870048176 140012870048208 140012870048128 140012870048176
2 73042 48
STACK RESTORED

–––––––––– gc_collect ––––––––––
from begin: 629280
from end:   629792
to begin:   628752
to end:     629264
free_ptr:   629768
Starting heap:
  PTR: 629280 --> 2
  PTR: 629288 --> 73728
  PTR: 629296 --> 2
  PTR: 629304 --> 72448
  PTR: 629312 --> 42
  PTR: 629320 --> 2
  PTR: 629328 --> 72798
  PTR: 629336 --> 12
  PTR: 629344 --> 0
  PTR: 629352 --> 0
  PTR: 629360 --> 0
  PTR: 629368 --> 0
  PTR: 629376 --> 0
  PTR: 629384 --> 0
  PTR: 629392 --> 0
  PTR: 629400 --> 0
  PTR: 629408 --> 0
  PTR: 629416 --> 0
  PTR: 629424 --> 0
  PTR: 629432 --> 0
  PTR: 629440 --> 629489
  PTR: 629448 --> 73216
  PTR: 629456 --> 73984
  PTR: 629464 --> 140012870048432
  PTR: 629472 --> 73772
  PTR: 629480 --> 48
  PTR: 629488 --> 2
  PTR: 629496 --> 73984
  PTR: 629504 --> 8
  PTR: 629512 --> 140012870048240
  PTR: 629520 --> 140012870048288
  PTR: 629528 --> 72798
  PTR: 629536 --> 10
  PTR: 629544 --> 2
  PTR: 629552 --> 73984
  PTR: 629560 --> 2
  PTR: 629568 --> 73216
  PTR: 629576 --> 42
  PTR: 629584 --> 2
  PTR: 629592 --> 73042
  PTR: 629600 --> 12
  PTR: 629608 --> 0
  PTR: 629616 --> 0
  PTR: 629624 --> 0
  PTR: 629632 --> 0
  PTR: 629640 --> 0
  PTR: 629648 --> 0
  PTR: 629656 --> 0
  PTR: 629664 --> 0
  PTR: 629672 --> 0
  PTR: 629680 --> 0
  PTR: 629688 --> 0
  PTR: 629696 --> 0
  PTR: 629704 --> 73984
  PTR: 629712 --> 73216
  PTR: 629720 --> 629545
  PTR: 629728 --> 140012870048320
  PTR: 629736 --> 74676
  PTR: 629744 --> 48
  PTR: 629752 --> 2
  PTR: 629760 --> 74496
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 629281
    OBJ PTR: 629280 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629280 -> 628753
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 629297
    OBJ PTR: 629296 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629296 -> 628769
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36893 or 73786
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 0 or 0
  PTR: 140012870048368
    no heap ptr of value: 0 or 0
  PTR: 140012870048360
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048352
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048344
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048336
    OBJ PTR: 629313
    OBJ PTR: 629312 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 629312 -> 628785
  PTR: 140012870048328
    no heap ptr of value: 96 or 192
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
  PTR: 140012870048312
    no heap ptr of value: 36742 or 73484
  PTR: 140012870048304
    no heap ptr of value: 70006435024184 or 140012870048368
  PTR: 140012870048296
    no heap ptr of value: 0 or 0
  PTR: 140012870048288
    no heap ptr of value: 0 or 0
  PTR: 140012870048280
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048272
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 140012870048264
    no heap ptr of value: 0 or 0
  PTR: 140012870048256
    no heap ptr of value: 0 or 0
  PTR: 140012870048248
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048240
    no heap ptr of value: 70006435024144 or 140012870048288
  PTR: 140012870048232
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048224
    OBJ PTR: 629577
    OBJ PTR: 629576 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 629576 -> 628961
  PTR: 140012870048216
    no heap ptr of value: 0 or 0
  PTR: 140012870048208
    no heap ptr of value: 0 or 0
  PTR: 140012870048200
    no heap ptr of value: 36679 or 73358
  PTR: 140012870048192
    no heap ptr of value: 70006435024128 or 140012870048256
  PTR: 140012870048184
    no heap ptr of value: 0 or 0
  PTR: 140012870048176
    no heap ptr of value: 0 or 0
  PTR: 140012870048168
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048160
    no heap ptr of value: 70006435024104 or 140012870048208
  PTR: 140012870048152
    OBJ PTR: 629545
    OBJ PTR: 629544 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629544 -> 629137
  PTR: 140012870048144
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048136
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048128
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 628752
  free_ptr: 629152
  PTR: 628752
    no heap ptr of value: 1 or 2
  PTR: 628760
    no heap ptr of value: 36864 or 73728
  PTR: 628768
    no heap ptr of value: 1 or 2
  PTR: 628776
    no heap ptr of value: 36224 or 72448
  PTR: 628784
    no heap ptr of value: 21 or 42
  PTR: 628792
    no heap ptr of value: 1 or 2
  PTR: 628800
    no heap ptr of value: 36399 or 72798
  PTR: 628808
    no heap ptr of value: 6 or 12
  PTR: 628816
    no heap ptr of value: 0 or 0
  PTR: 628824
    no heap ptr of value: 0 or 0
  PTR: 628832
    no heap ptr of value: 0 or 0
  PTR: 628840
    no heap ptr of value: 0 or 0
  PTR: 628848
    no heap ptr of value: 0 or 0
  PTR: 628856
    no heap ptr of value: 0 or 0
  PTR: 628864
    no heap ptr of value: 0 or 0
  PTR: 628872
    no heap ptr of value: 0 or 0
  PTR: 628880
    no heap ptr of value: 0 or 0
  PTR: 628888
    no heap ptr of value: 0 or 0
  PTR: 628896
    no heap ptr of value: 0 or 0
  PTR: 628904
    no heap ptr of value: 0 or 0
  PTR: 628912
    OBJ PTR: 629489
    OBJ PTR: 629488 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629488 -> 629153
  PTR: 628920
    no heap ptr of value: 36608 or 73216
  PTR: 628928
    no heap ptr of value: 36992 or 73984
  PTR: 628936
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 628944
    no heap ptr of value: 36886 or 73772
  PTR: 628952
    no heap ptr of value: 24 or 48
  PTR: 628960
    no heap ptr of value: 21 or 42
  PTR: 628968
    no heap ptr of value: 1 or 2
  PTR: 628976
    no heap ptr of value: 36521 or 73042
  PTR: 628984
    no heap ptr of value: 6 or 12
  PTR: 628992
    no heap ptr of value: 0 or 0
  PTR: 629000
    no heap ptr of value: 0 or 0
  PTR: 629008
    no heap ptr of value: 0 or 0
  PTR: 629016
    no heap ptr of value: 0 or 0
  PTR: 629024
    no heap ptr of value: 0 or 0
  PTR: 629032
    no heap ptr of value: 0 or 0
  PTR: 629040
    no heap ptr of value: 0 or 0
  PTR: 629048
    no heap ptr of value: 0 or 0
  PTR: 629056
    no heap ptr of value: 0 or 0
  PTR: 629064
    no heap ptr of value: 0 or 0
  PTR: 629072
    no heap ptr of value: 0 or 0
  PTR: 629080
    no heap ptr of value: 0 or 0
  PTR: 629088
    no heap ptr of value: 36992 or 73984
  PTR: 629096
    no heap ptr of value: 36608 or 73216
  PTR: 629104
    OBJ PTR: 629545
    OBJ PTR: 629544 -> 629137
    heap ptr: object already copied
    copied to: 629104; md: 629137
  PTR: 629112
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 629120
    no heap ptr of value: 37338 or 74676
  PTR: 629128
    no heap ptr of value: 24 or 48
  PTR: 629136
    no heap ptr of value: 1 or 2
  PTR: 629144
    no heap ptr of value: 36992 or 73984
  PTR: 629152
    no heap ptr of value: 1 or 2
  PTR: 629160
    no heap ptr of value: 36992 or 73984
Resulting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 42
  PTR: 628792 --> 2
  PTR: 628800 --> 72798
  PTR: 628808 --> 12
  PTR: 628816 --> 0
  PTR: 628824 --> 0
  PTR: 628832 --> 0
  PTR: 628840 --> 0
  PTR: 628848 --> 0
  PTR: 628856 --> 0
  PTR: 628864 --> 0
  PTR: 628872 --> 0
  PTR: 628880 --> 0
  PTR: 628888 --> 0
  PTR: 628896 --> 0
  PTR: 628904 --> 0
  PTR: 628912 --> 629153
  PTR: 628920 --> 73216
  PTR: 628928 --> 73984
  PTR: 628936 --> 140012870048432
  PTR: 628944 --> 73772
  PTR: 628952 --> 48
  PTR: 628960 --> 42
  PTR: 628968 --> 2
  PTR: 628976 --> 73042
  PTR: 628984 --> 12
  PTR: 628992 --> 0
  PTR: 629000 --> 0
  PTR: 629008 --> 0
  PTR: 629016 --> 0
  PTR: 629024 --> 0
  PTR: 629032 --> 0
  PTR: 629040 --> 0
  PTR: 629048 --> 0
  PTR: 629056 --> 0
  PTR: 629064 --> 0
  PTR: 629072 --> 0
  PTR: 629080 --> 0
  PTR: 629088 --> 73984
  PTR: 629096 --> 73216
  PTR: 629104 --> 629137
  PTR: 629112 --> 140012870048320
  PTR: 629120 --> 74676
  PTR: 629128 --> 48
  PTR: 629136 --> 2
  PTR: 629144 --> 73984
  PTR: 629152 --> 2
  PTR: 629160 --> 73984
––––––––––––––––––––––––––––––––
INVOKE_DELIM_CONT END
RT_POP_DELIM: 140012870048208 74676 629808 629856
RT_PUSH_DELIM: 140012870048208 140012870048176 74676 629856
INVOKE_DELIM_CONT START
74676 628960 10 140012870048176 140012870048208 140012870048128 140012870048176
2 73042 48
STACK RESTORED

–––––––––– gc_collect ––––––––––
from begin: 628752
from end:   629264
to begin:   629280
to end:     629792
free_ptr:   629224
Starting heap:
  PTR: 628752 --> 2
  PTR: 628760 --> 73728
  PTR: 628768 --> 2
  PTR: 628776 --> 72448
  PTR: 628784 --> 42
  PTR: 628792 --> 2
  PTR: 628800 --> 72798
  PTR: 628808 --> 12
  PTR: 628816 --> 0
  PTR: 628824 --> 0
  PTR: 628832 --> 0
  PTR: 628840 --> 0
  PTR: 628848 --> 0
  PTR: 628856 --> 0
  PTR: 628864 --> 0
  PTR: 628872 --> 0
  PTR: 628880 --> 0
  PTR: 628888 --> 0
  PTR: 628896 --> 0
  PTR: 628904 --> 0
  PTR: 628912 --> 629153
  PTR: 628920 --> 73216
  PTR: 628928 --> 73984
  PTR: 628936 --> 140012870048432
  PTR: 628944 --> 73772
  PTR: 628952 --> 48
  PTR: 628960 --> 42
  PTR: 628968 --> 2
  PTR: 628976 --> 73042
  PTR: 628984 --> 12
  PTR: 628992 --> 0
  PTR: 629000 --> 0
  PTR: 629008 --> 0
  PTR: 629016 --> 0
  PTR: 629024 --> 0
  PTR: 629032 --> 0
  PTR: 629040 --> 0
  PTR: 629048 --> 0
  PTR: 629056 --> 0
  PTR: 629064 --> 0
  PTR: 629072 --> 0
  PTR: 629080 --> 0
  PTR: 629088 --> 73984
  PTR: 629096 --> 73216
  PTR: 629104 --> 629137
  PTR: 629112 --> 140012870048320
  PTR: 629120 --> 74676
  PTR: 629128 --> 48
  PTR: 629136 --> 2
  PTR: 629144 --> 73984
  PTR: 629152 --> 2
  PTR: 629160 --> 73984
  PTR: 629168 --> 8
  PTR: 629176 --> 140012870048128
  PTR: 629184 --> 140012870048176
  PTR: 629192 --> 73042
  PTR: 629200 --> 2
  PTR: 629208 --> 2
  PTR: 629216 --> 74496
Scanning stack...
  PTR: 140012870048448
    OBJ PTR: 628753
    OBJ PTR: 628752 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628752 -> 629281
  PTR: 140012870048440
    no heap ptr of value: 36864 or 73728
  PTR: 140012870048432
    no heap ptr of value: 36224 or 72448
  PTR: 140012870048424
    no heap ptr of value: 37546 or 75092
  PTR: 140012870048416
    no heap ptr of value: 70006435024280 or 140012870048560
  PTR: 140012870048408
    OBJ PTR: 628769
    OBJ PTR: 628768 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 628768 -> 629297
  PTR: 140012870048400
    no heap ptr of value: 0 or 0
  PTR: 140012870048392
    no heap ptr of value: 36893 or 73786
  PTR: 140012870048384
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 140012870048376
    no heap ptr of value: 0 or 0
  PTR: 140012870048368
    no heap ptr of value: 0 or 0
  PTR: 140012870048360
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048352
    no heap ptr of value: 70006435024200 or 140012870048400
  PTR: 140012870048344
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048336
    OBJ PTR: 628785
    OBJ PTR: 628784 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 628784 -> 629313
  PTR: 140012870048328
    no heap ptr of value: 96 or 192
  PTR: 140012870048320
    no heap ptr of value: 0 or 0
  PTR: 140012870048312
    no heap ptr of value: 36742 or 73484
  PTR: 140012870048304
    no heap ptr of value: 70006435024184 or 140012870048368
  PTR: 140012870048296
    no heap ptr of value: 0 or 0
  PTR: 140012870048288
    no heap ptr of value: 0 or 0
  PTR: 140012870048280
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048272
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 140012870048264
    no heap ptr of value: 0 or 0
  PTR: 140012870048256
    no heap ptr of value: 0 or 0
  PTR: 140012870048248
    no heap ptr of value: 37142 or 74284
  PTR: 140012870048240
    no heap ptr of value: 70006435024144 or 140012870048288
  PTR: 140012870048232
    no heap ptr of value: 37248 or 74496
  PTR: 140012870048224
    OBJ PTR: 628961
    OBJ PTR: 628960 -> 42
    heap ptr: copying object of 22 words...
    heap ptr: object 628960 -> 629489
  PTR: 140012870048216
    no heap ptr of value: 31 or 62
  PTR: 140012870048208
    no heap ptr of value: 0 or 0
  PTR: 140012870048200
    no heap ptr of value: 36742 or 73484
  PTR: 140012870048192
    no heap ptr of value: 70006435024128 or 140012870048256
  PTR: 140012870048184
    no heap ptr of value: 0 or 0
  PTR: 140012870048176
    no heap ptr of value: 0 or 0
  PTR: 140012870048168
    no heap ptr of value: 37338 or 74676
  PTR: 140012870048160
    no heap ptr of value: 70006435024104 or 140012870048208
  PTR: 140012870048152
    OBJ PTR: 629137
    OBJ PTR: 629136 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629136 -> 629665
  PTR: 140012870048144
    no heap ptr of value: 36608 or 73216
  PTR: 140012870048136
    no heap ptr of value: 36992 or 73984
  PTR: 140012870048128
    no heap ptr of value: 0 or 0
Scanning to-space...
  to begin: 629280
  free_ptr: 629680
  PTR: 629280
    no heap ptr of value: 1 or 2
  PTR: 629288
    no heap ptr of value: 36864 or 73728
  PTR: 629296
    no heap ptr of value: 1 or 2
  PTR: 629304
    no heap ptr of value: 36224 or 72448
  PTR: 629312
    no heap ptr of value: 21 or 42
  PTR: 629320
    no heap ptr of value: 1 or 2
  PTR: 629328
    no heap ptr of value: 36399 or 72798
  PTR: 629336
    no heap ptr of value: 6 or 12
  PTR: 629344
    no heap ptr of value: 0 or 0
  PTR: 629352
    no heap ptr of value: 0 or 0
  PTR: 629360
    no heap ptr of value: 0 or 0
  PTR: 629368
    no heap ptr of value: 0 or 0
  PTR: 629376
    no heap ptr of value: 0 or 0
  PTR: 629384
    no heap ptr of value: 0 or 0
  PTR: 629392
    no heap ptr of value: 0 or 0
  PTR: 629400
    no heap ptr of value: 0 or 0
  PTR: 629408
    no heap ptr of value: 0 or 0
  PTR: 629416
    no heap ptr of value: 0 or 0
  PTR: 629424
    no heap ptr of value: 0 or 0
  PTR: 629432
    no heap ptr of value: 0 or 0
  PTR: 629440
    OBJ PTR: 629153
    OBJ PTR: 629152 -> 2
    heap ptr: copying object of 2 words...
    heap ptr: object 629152 -> 629681
  PTR: 629448
    no heap ptr of value: 36608 or 73216
  PTR: 629456
    no heap ptr of value: 36992 or 73984
  PTR: 629464
    no heap ptr of value: 70006435024216 or 140012870048432
  PTR: 629472
    no heap ptr of value: 36886 or 73772
  PTR: 629480
    no heap ptr of value: 24 or 48
  PTR: 629488
    no heap ptr of value: 21 or 42
  PTR: 629496
    no heap ptr of value: 1 or 2
  PTR: 629504
    no heap ptr of value: 36521 or 73042
  PTR: 629512
    no heap ptr of value: 6 or 12
  PTR: 629520
    no heap ptr of value: 0 or 0
  PTR: 629528
    no heap ptr of value: 0 or 0
  PTR: 629536
    no heap ptr of value: 0 or 0
  PTR: 629544
    no heap ptr of value: 0 or 0
  PTR: 629552
    no heap ptr of value: 0 or 0
  PTR: 629560
    no heap ptr of value: 0 or 0
  PTR: 629568
    no heap ptr of value: 0 or 0
  PTR: 629576
    no heap ptr of value: 0 or 0
  PTR: 629584
    no heap ptr of value: 0 or 0
  PTR: 629592
    no heap ptr of value: 0 or 0
  PTR: 629600
    no heap ptr of value: 0 or 0
  PTR: 629608
    no heap ptr of value: 0 or 0
  PTR: 629616
    no heap ptr of value: 36992 or 73984
  PTR: 629624
    no heap ptr of value: 36608 or 73216
  PTR: 629632
    OBJ PTR: 629137
    OBJ PTR: 629136 -> 629665
    heap ptr: object already copied
    copied to: 629632; md: 629665
  PTR: 629640
    no heap ptr of value: 70006435024160 or 140012870048320
  PTR: 629648
    no heap ptr of value: 37338 or 74676
  PTR: 629656
    no heap ptr of value: 24 or 48
  PTR: 629664
    no heap ptr of value: 1 or 2
  PTR: 629672
    no heap ptr of value: 36992 or 73984
  PTR: 629680
    no heap ptr of value: 1 or 2
  PTR: 629688
    no heap ptr of value: 36992 or 73984
Resulting heap:
  PTR: 629280 --> 2
  PTR: 629288 --> 73728
  PTR: 629296 --> 2
  PTR: 629304 --> 72448
  PTR: 629312 --> 42
  PTR: 629320 --> 2
  PTR: 629328 --> 72798
  PTR: 629336 --> 12
  PTR: 629344 --> 0
  PTR: 629352 --> 0
  PTR: 629360 --> 0
  PTR: 629368 --> 0
  PTR: 629376 --> 0
  PTR: 629384 --> 0
  PTR: 629392 --> 0
  PTR: 629400 --> 0
  PTR: 629408 --> 0
  PTR: 629416 --> 0
  PTR: 629424 --> 0
  PTR: 629432 --> 0
  PTR: 629440 --> 629681
  PTR: 629448 --> 73216
  PTR: 629456 --> 73984
  PTR: 629464 --> 140012870048432
  PTR: 629472 --> 73772
  PTR: 629480 --> 48
  PTR: 629488 --> 42
  PTR: 629496 --> 2
  PTR: 629504 --> 73042
  PTR: 629512 --> 12
  PTR: 629520 --> 0
  PTR: 629528 --> 0
  PTR: 629536 --> 0
  PTR: 629544 --> 0
  PTR: 629552 --> 0
  PTR: 629560 --> 0
  PTR: 629568 --> 0
  PTR: 629576 --> 0
  PTR: 629584 --> 0
  PTR: 629592 --> 0
  PTR: 629600 --> 0
  PTR: 629608 --> 0
  PTR: 629616 --> 73984
  PTR: 629624 --> 73216
  PTR: 629632 --> 629665
  PTR: 629640 --> 140012870048320
  PTR: 629648 --> 74676
  PTR: 629656 --> 48
  PTR: 629664 --> 2
  PTR: 629672 --> 73984
  PTR: 629680 --> 2
  PTR: 629688 --> 73984
––––––––––––––––––––––––––––––––
INVOKE_DELIM_CONT END
RT_POP_DELIM: 140012870048208 74676 629808 629856
RT_POP_DELIM: 140012870048320 74676 628704 629808
RT_POP_DELIM: 140012870048432 73786 628368 628704
202

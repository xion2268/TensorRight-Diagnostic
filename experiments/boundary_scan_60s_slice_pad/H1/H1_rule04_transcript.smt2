;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 15:14:46.888763586 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /home/danda/tools/cvc5-poly-install/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [15:14:46.891] [Timeout: 5s] Sending:
(set-option :print-success true)
; [15:14:46.893] Received: success
; [15:14:46.895] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [15:14:46.896] Received: success
; [15:14:46.898] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [15:14:46.900] Received: success
; [15:14:46.901] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [15:14:46.903] Received: success
; [15:14:46.905] Sending:
(set-logic ALL) ; external query, using all logics.
; [15:14:46.906] Received: success
; [15:14:46.908] Sending:
(declare-fun s0 () Int)
; [15:14:46.910] Received: success
; [15:14:46.912] Sending:
(declare-fun s1 () Int)
; [15:14:46.913] Received: success
; [15:14:46.915] Sending:
(declare-fun s2 () Int)
; [15:14:46.917] Received: success
; [15:14:46.919] Sending:
(declare-fun s3 () Int)
; [15:14:46.920] Received: success
; [15:14:46.922] Sending:
(declare-fun s4 () Int)
; [15:14:46.924] Received: success
; [15:14:46.926] Sending:
(declare-fun s5 () Int)
; [15:14:46.928] Received: success
; [15:14:46.929] Sending:
(declare-fun s6 () Int)
; [15:14:46.931] Received: success
; [15:14:46.933] Sending:
(declare-fun s7 () Int)
; [15:14:46.935] Received: success
; [15:14:46.936] Sending:
(declare-fun s8 () Bool)
; [15:14:46.938] Received: success
; [15:14:46.940] Sending:
(define-fun s9 () Int 0)
; [15:14:46.942] Received: success
; [15:14:46.944] Sending:
(declare-fun tfunc2_80 (Int) Bool)
; [15:14:46.946] Received: success
; [15:14:46.947] Sending:
(define-fun s10 () Bool (tfunc2_80 s9))
; [15:14:46.949] Received: success
; [15:14:46.951] Sending:
(define-fun s12 () Int (- 1))
; [15:14:46.953] Received: success
; [15:14:46.954] Sending:
(define-fun s17 () Int 1)
; [15:14:46.956] Received: success
; [15:14:46.958] Sending:
(define-fun s11 () Int (+ s1 s2))
; [15:14:46.959] Received: success
; [15:14:46.961] Sending:
(define-fun s13 () Int (+ s1 s12))
; [15:14:46.963] Received: success
; [15:14:46.964] Sending:
(define-fun s14 () Int (* s3 s13))
; [15:14:46.966] Received: success
; [15:14:46.968] Sending:
(define-fun s15 () Int (+ s11 s14))
; [15:14:46.970] Received: success
; [15:14:46.971] Sending:
(define-fun s16 () Bool (= s0 s15))
; [15:14:46.973] Received: success
; [15:14:46.975] Sending:
(define-fun s18 () Int (+ s3 s17))
; [15:14:46.976] Received: success
; [15:14:46.978] Sending:
(define-fun s19 () Bool (= s4 s18))
; [15:14:46.980] Received: success
; [15:14:46.981] Sending:
(define-fun s20 () Bool (and s16 s19))
; [15:14:46.983] Received: success
; [15:14:46.985] Sending:
(define-fun s21 () Bool (= s2 s5))
; [15:14:46.987] Received: success
; [15:14:46.988] Sending:
(define-fun s22 () Bool (and s20 s21))
; [15:14:46.990] Received: success
; [15:14:46.992] Sending:
(define-fun s23 () Bool (<= s9 s3))
; [15:14:46.994] Received: success
; [15:14:46.996] Sending:
(define-fun s24 () Bool (and s22 s23))
; [15:14:46.997] Received: success
; [15:14:46.999] Sending:
(define-fun s25 () Bool (<= s9 s6))
; [15:14:47.001] Received: success
; [15:14:47.002] Sending:
(define-fun s26 () Bool (and s24 s25))
; [15:14:47.004] Received: success
; [15:14:47.006] Sending:
(define-fun s27 () Bool (<= s9 s2))
; [15:14:47.008] Received: success
; [15:14:47.009] Sending:
(define-fun s28 () Bool (and s26 s27))
; [15:14:47.011] Received: success
; [15:14:47.013] Sending:
(define-fun s29 () Bool (<= s9 s1))
; [15:14:47.015] Received: success
; [15:14:47.016] Sending:
(define-fun s30 () Bool (and s28 s29))
; [15:14:47.018] Received: success
; [15:14:47.020] Sending:
(define-fun s31 () Int (+ s2 s6))
; [15:14:47.022] Received: success
; [15:14:47.026] Sending:
(define-fun s32 () Int (- s1))
; [15:14:47.027] Received: success
; [15:14:47.029] Sending:
(define-fun s33 () Bool (<= s12 s32))
; [15:14:47.031] Received: success
; [15:14:47.032] Sending:
(define-fun s34 () Int (+ s1 s14))
; [15:14:47.034] Received: success
; [15:14:47.036] Sending:
(define-fun s35 () Int (ite s33 s1 s34))
; [15:14:47.038] Received: success
; [15:14:47.039] Sending:
(define-fun s36 () Int (+ s31 s35))
; [15:14:47.041] Received: success
; [15:14:47.043] Sending:
(define-fun s37 () Bool (<= s9 s36))
; [15:14:47.044] Received: success
; [15:14:47.046] Sending:
(define-fun s38 () Bool (and s23 s37))
; [15:14:47.048] Received: success
; [15:14:47.049] Sending:
(define-fun s39 () Bool (and s29 s38))
; [15:14:47.051] Received: success
; [15:14:47.053] Sending:
(define-fun s40 () Bool (<= s9 s5))
; [15:14:47.055] Received: success
; [15:14:47.057] Sending:
(define-fun s41 () Bool (<= s5 s0))
; [15:14:47.058] Received: success
; [15:14:47.060] Sending:
(define-fun s42 () Bool (< s9 s4))
; [15:14:47.062] Received: success
; [15:14:47.063] Sending:
(define-fun s43 () Bool (<= s0 s36))
; [15:14:47.065] Received: success
; [15:14:47.067] Sending:
(define-fun s44 () Bool (distinct s4 s9))
; [15:14:47.068] Received: success
; [15:14:47.070] Sending:
(define-fun s45 () Bool (and s43 s44))
; [15:14:47.072] Received: success
; [15:14:47.074] Sending:
(define-fun s46 () Bool (and s42 s45))
; [15:14:47.075] Received: success
; [15:14:47.077] Sending:
(define-fun s47 () Bool (and s41 s46))
; [15:14:47.079] Received: success
; [15:14:47.080] Sending:
(define-fun s48 () Bool (and s40 s47))
; [15:14:47.082] Received: success
; [15:14:47.083] Sending:
(define-fun s49 () Bool (and s39 s48))
; [15:14:47.085] Received: success
; [15:14:47.087] Sending:
(define-fun s50 () Bool (<= s9 s7))
; [15:14:47.089] Received: success
; [15:14:47.091] Sending:
(define-fun s51 () Bool (= s4 s9))
; [15:14:47.092] Received: success
; [15:14:47.094] Sending:
(define-fun s52 () Int (- s5))
; [15:14:47.096] Received: success
; [15:14:47.098] Sending:
(define-fun s53 () Int (+ s0 s52))
; [15:14:47.100] Received: success
; [15:14:47.102] Sending:
(define-fun s54 () Int (+ s4 s53))
; [15:14:47.103] Received: success
; [15:14:47.105] Sending:
(define-fun s55 () Int (+ s12 s54))
; [15:14:47.107] Received: success
; [15:14:47.108] Sending:
(define-fun s56 () Int (mod s55 s4))
; [15:14:47.110] Received: success
; [15:14:47.112] Sending:
(define-fun s57 () Int (ite s51 s55 s56))
; [15:14:47.114] Received: success
; [15:14:47.115] Sending:
(define-fun s58 () Bool (>= s55 s9))
; [15:14:47.117] Received: success
; [15:14:47.119] Sending:
(define-fun s59 () Bool (= s9 s57))
; [15:14:47.120] Received: success
; [15:14:47.122] Sending:
(define-fun s60 () Bool (or s58 s59))
; [15:14:47.124] Received: success
; [15:14:47.126] Sending:
(define-fun s61 () Bool (> s4 s9))
; [15:14:47.127] Received: success
; [15:14:47.129] Sending:
(define-fun s62 () Int (ite s61 s17 s12))
; [15:14:47.131] Received: success
; [15:14:47.132] Sending:
(define-fun s63 () Int (ite s60 s9 s62))
; [15:14:47.134] Received: success
; [15:14:47.136] Sending:
(define-fun s64 () Int (* s4 s63))
; [15:14:47.138] Received: success
; [15:14:47.140] Sending:
(define-fun s65 () Int (- s57 s64))
; [15:14:47.141] Received: success
; [15:14:47.143] Sending:
(define-fun s66 () Int (ite s51 s55 s65))
; [15:14:47.145] Received: success
; [15:14:47.147] Sending:
(define-fun s67 () Bool (> s66 s9))
; [15:14:47.148] Received: success
; [15:14:47.150] Sending:
(define-fun s68 () Bool (< s66 s9))
; [15:14:47.153] Received: success
; [15:14:47.155] Sending:
(define-fun s69 () Int (ite s68 s12 s66))
; [15:14:47.157] Received: success
; [15:14:47.158] Sending:
(define-fun s70 () Int (ite s67 s17 s69))
; [15:14:47.160] Received: success
; [15:14:47.162] Sending:
(define-fun s71 () Bool (< s4 s9))
; [15:14:47.164] Received: success
; [15:14:47.166] Sending:
(define-fun s72 () Int (ite s71 s12 s4))
; [15:14:47.167] Received: success
; [15:14:47.169] Sending:
(define-fun s73 () Int (ite s61 s17 s72))
; [15:14:47.171] Received: success
; [15:14:47.172] Sending:
(define-fun s74 () Int (- s73))
; [15:14:47.174] Received: success
; [15:14:47.176] Sending:
(define-fun s75 () Bool (= s70 s74))
; [15:14:47.178] Received: success
; [15:14:47.180] Sending:
(define-fun s76 () Int (div s55 s4))
; [15:14:47.181] Received: success
; [15:14:47.183] Sending:
(define-fun s77 () Int (ite s51 s9 s76))
; [15:14:47.185] Received: success
; [15:14:47.187] Sending:
(define-fun s78 () Int (+ s63 s77))
; [15:14:47.188] Received: success
; [15:14:47.190] Sending:
(define-fun s79 () Int (ite s51 s9 s78))
; [15:14:47.192] Received: success
; [15:14:47.194] Sending:
(define-fun s80 () Int (- s79 s17))
; [15:14:47.196] Received: success
; [15:14:47.197] Sending:
(define-fun s81 () Int (ite s75 s80 s79))
; [15:14:47.199] Received: success
; [15:14:47.201] Sending:
(define-fun s82 () Int (ite s51 s9 s81))
; [15:14:47.203] Received: success
; [15:14:47.205] Sending:
(define-fun s83 () Bool (< s7 s82))
; [15:14:47.207] Received: success
; [15:14:47.208] Sending:
(define-fun s84 () Bool (and s50 s83))
; [15:14:47.210] Received: success
; [15:14:47.212] Sending:
(define-fun s85 () Int (* s4 s7))
; [15:14:47.214] Received: success
; [15:14:47.216] Sending:
(define-fun s86 () Int (+ s5 s85))
; [15:14:47.218] Received: success
; [15:14:47.220] Sending:
(define-fun s87 () Bool (<= s9 s86))
; [15:14:47.222] Received: success
; [15:14:47.224] Sending:
(define-fun s88 () Bool (< s86 s36))
; [15:14:47.226] Received: success
; [15:14:47.227] Sending:
(define-fun s89 () Bool (and s87 s88))
; [15:14:47.229] Received: success
; [15:14:47.231] Sending:
(define-fun s90 () Bool (distinct s3 s12))
; [15:14:47.233] Received: success
; [15:14:47.235] Sending:
(define-fun s91 () Bool (< s86 s2))
; [15:14:47.236] Received: success
; [15:14:47.238] Sending:
(define-fun s92 () Int (+ s2 s35))
; [15:14:47.240] Received: success
; [15:14:47.242] Sending:
(define-fun s93 () Bool (<= s92 s86))
; [15:14:47.244] Received: success
; [15:14:47.246] Sending:
(define-fun s94 () Bool (= s9 s18))
; [15:14:47.248] Received: success
; [15:14:47.253] Sending:
(define-fun s95 () Int (- s2))
; [15:14:47.255] Received: success
; [15:14:47.257] Sending:
(define-fun s96 () Int (+ s86 s95))
; [15:14:47.259] Received: success
; [15:14:47.260] Sending:
(define-fun s97 () Int (mod s96 s18))
; [15:14:47.262] Received: success
; [15:14:47.264] Sending:
(define-fun s98 () Int (ite s94 s96 s97))
; [15:14:47.266] Received: success
; [15:14:47.267] Sending:
(define-fun s99 () Bool (>= s96 s9))
; [15:14:47.269] Received: success
; [15:14:47.271] Sending:
(define-fun s100 () Bool (= s9 s98))
; [15:14:47.273] Received: success
; [15:14:47.274] Sending:
(define-fun s101 () Bool (or s99 s100))
; [15:14:47.276] Received: success
; [15:14:47.277] Sending:
(define-fun s102 () Bool (> s18 s9))
; [15:14:47.279] Received: success
; [15:14:47.281] Sending:
(define-fun s103 () Int (ite s102 s17 s12))
; [15:14:47.282] Received: success
; [15:14:47.284] Sending:
(define-fun s104 () Int (ite s101 s9 s103))
; [15:14:47.286] Received: success
; [15:14:47.288] Sending:
(define-fun s105 () Int (* s18 s104))
; [15:14:47.290] Received: success
; [15:14:47.292] Sending:
(define-fun s106 () Int (- s98 s105))
; [15:14:47.294] Received: success
; [15:14:47.295] Sending:
(define-fun s107 () Int (ite s94 s96 s106))
; [15:14:47.297] Received: success
; [15:14:47.299] Sending:
(define-fun s108 () Bool (> s107 s9))
; [15:14:47.301] Received: success
; [15:14:47.303] Sending:
(define-fun s109 () Bool (< s107 s9))
; [15:14:47.305] Received: success
; [15:14:47.306] Sending:
(define-fun s110 () Int (ite s109 s12 s107))
; [15:14:47.308] Received: success
; [15:14:47.310] Sending:
(define-fun s111 () Int (ite s108 s17 s110))
; [15:14:47.311] Received: success
; [15:14:47.313] Sending:
(define-fun s112 () Bool (< s18 s9))
; [15:14:47.315] Received: success
; [15:14:47.317] Sending:
(define-fun s113 () Int (ite s112 s12 s18))
; [15:14:47.319] Received: success
; [15:14:47.320] Sending:
(define-fun s114 () Int (ite s102 s17 s113))
; [15:14:47.322] Received: success
; [15:14:47.324] Sending:
(define-fun s115 () Int (- s114))
; [15:14:47.326] Received: success
; [15:14:47.328] Sending:
(define-fun s116 () Bool (= s111 s115))
; [15:14:47.330] Received: success
; [15:14:47.332] Sending:
(define-fun s117 () Int (+ s18 s107))
; [15:14:47.333] Received: success
; [15:14:47.335] Sending:
(define-fun s118 () Int (ite s116 s117 s107))
; [15:14:47.337] Received: success
; [15:14:47.339] Sending:
(define-fun s119 () Int (ite s94 s96 s118))
; [15:14:47.340] Received: success
; [15:14:47.342] Sending:
(define-fun s120 () Bool (distinct s9 s119))
; [15:14:47.344] Received: success
; [15:14:47.346] Sending:
(define-fun s121 () Bool (or s93 s120))
; [15:14:47.348] Received: success
; [15:14:47.349] Sending:
(define-fun s122 () Bool (or s91 s121))
; [15:14:47.351] Received: success
; [15:14:47.353] Sending:
(define-fun s123 () Int (div s96 s18))
; [15:14:47.354] Received: success
; [15:14:47.356] Sending:
(define-fun s124 () Int (ite s94 s9 s123))
; [15:14:47.358] Received: success
; [15:14:47.360] Sending:
(define-fun s125 () Int (+ s104 s124))
; [15:14:47.361] Received: success
; [15:14:47.363] Sending:
(define-fun s126 () Int (ite s94 s9 s125))
; [15:14:47.365] Received: success
; [15:14:47.366] Sending:
(define-fun s127 () Int (- s126 s17))
; [15:14:47.368] Received: success
; [15:14:47.370] Sending:
(define-fun s128 () Int (ite s116 s127 s126))
; [15:14:47.371] Received: success
; [15:14:47.373] Sending:
(define-fun s129 () Int (ite s94 s9 s128))
; [15:14:47.375] Received: success
; [15:14:47.376] Sending:
(define-fun s130 () Bool (<= s9 s129))
; [15:14:47.378] Received: success
; [15:14:47.380] Sending:
(define-fun s131 () Bool (< s129 s1))
; [15:14:47.381] Received: success
; [15:14:47.383] Sending:
(define-fun s132 () Bool (and s130 s131))
; [15:14:47.385] Received: success
; [15:14:47.386] Sending:
(define-fun s133 () Bool (or s122 s132))
; [15:14:47.388] Received: success
; [15:14:47.390] Sending:
(define-fun s134 () Bool (and s90 s133))
; [15:14:47.392] Received: success
; [15:14:47.393] Sending:
(define-fun s135 () Bool (and s89 s134))
; [15:14:47.395] Received: success
; [15:14:47.397] Sending:
(define-fun s136 () Bool (and s84 s135))
; [15:14:47.399] Received: success
; [15:14:47.400] Sending:
(define-fun s137 () Bool (< s7 s1))
; [15:14:47.402] Received: success
; [15:14:47.403] Sending:
(define-fun s138 () Bool (and s50 s137))
; [15:14:47.405] Received: success
; [15:14:47.407] Sending:
(define-fun s139 () Bool (= s1 s82))
; [15:14:47.409] Received: success
; [15:14:47.410] Sending:
(define-fun s140 () Bool (tfunc2_80 s129))
; [15:14:47.412] Received: success
; [15:14:47.414] Sending:
(define-fun s141 () Bool (ite s122 s8 s140))
; [15:14:47.415] Received: success
; [15:14:47.417] Sending:
(define-fun s142 () Bool (tfunc2_80 s7))
; [15:14:47.419] Received: success
; [15:14:47.420] Sending:
(define-fun s143 () Bool (= s141 s142))
; [15:14:47.422] Received: success
; [15:14:47.424] Sending:
(define-fun s144 () Bool (and s139 s143))
; [15:14:47.426] Received: success
; [15:14:47.428] Sending:
(define-fun s145 () Bool (and s138 s144))
; [15:14:47.429] Received: success
; [15:14:47.431] Sending:
(define-fun s146 () Bool (and s136 s145))
; [15:14:47.433] Received: success
; [15:14:47.434] Sending:
(define-fun s147 () Bool (and s29 s146))
; [15:14:47.436] Received: success
; [15:14:47.438] Sending:
(define-fun s148 () Bool (and s49 s147))
; [15:14:47.440] Received: success
; [15:14:47.441] Sending:
(define-fun s149 () Bool (and s30 s148))
; [15:14:47.443] Received: success
; [15:14:47.445] Sending:
(assert s149)
; [15:14:47.446] Received: success
; [15:14:47.448] Sending:
(check-sat)

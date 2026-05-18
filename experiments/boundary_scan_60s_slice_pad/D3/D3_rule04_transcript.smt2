;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 15:13:15.087880632 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /home/danda/tools/cvc5-poly-install/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [15:13:15.090] [Timeout: 5s] Sending:
(set-option :print-success true)
; [15:13:15.092] Received: success
; [15:13:15.094] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [15:13:15.095] Received: success
; [15:13:15.097] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [15:13:15.098] Received: success
; [15:13:15.100] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [15:13:15.101] Received: success
; [15:13:15.103] Sending:
(set-logic ALL) ; external query, using all logics.
; [15:13:15.105] Received: success
; [15:13:15.107] Sending:
(declare-fun s0 () Int)
; [15:13:15.108] Received: success
; [15:13:15.110] Sending:
(declare-fun s1 () Int)
; [15:13:15.112] Received: success
; [15:13:15.114] Sending:
(declare-fun s2 () Int)
; [15:13:15.115] Received: success
; [15:13:15.117] Sending:
(declare-fun s3 () Int)
; [15:13:15.119] Received: success
; [15:13:15.121] Sending:
(declare-fun s4 () Int)
; [15:13:15.122] Received: success
; [15:13:15.124] Sending:
(declare-fun s5 () Int)
; [15:13:15.126] Received: success
; [15:13:15.128] Sending:
(declare-fun s6 () Int)
; [15:13:15.129] Received: success
; [15:13:15.131] Sending:
(declare-fun s7 () Int)
; [15:13:15.133] Received: success
; [15:13:15.135] Sending:
(declare-fun s8 () Bool)
; [15:13:15.137] Received: success
; [15:13:15.138] Sending:
(define-fun s9 () Int 0)
; [15:13:15.141] Received: success
; [15:13:15.142] Sending:
(declare-fun tfunc2_80 (Int) Bool)
; [15:13:15.144] Received: success
; [15:13:15.146] Sending:
(define-fun s10 () Bool (tfunc2_80 s9))
; [15:13:15.148] Received: success
; [15:13:15.150] Sending:
(define-fun s13 () Int (- 1))
; [15:13:15.151] Received: success
; [15:13:15.153] Sending:
(define-fun s19 () Int 1)
; [15:13:15.155] Received: success
; [15:13:15.157] Sending:
(define-fun s11 () Bool (<= s9 s0))
; [15:13:15.159] Received: success
; [15:13:15.160] Sending:
(define-fun s12 () Int (+ s2 s3))
; [15:13:15.162] Received: success
; [15:13:15.164] Sending:
(define-fun s14 () Int (+ s2 s13))
; [15:13:15.166] Received: success
; [15:13:15.167] Sending:
(define-fun s15 () Int (* s4 s14))
; [15:13:15.169] Received: success
; [15:13:15.171] Sending:
(define-fun s16 () Int (+ s12 s15))
; [15:13:15.173] Received: success
; [15:13:15.175] Sending:
(define-fun s17 () Bool (= s1 s16))
; [15:13:15.176] Received: success
; [15:13:15.178] Sending:
(define-fun s18 () Bool (and s11 s17))
; [15:13:15.180] Received: success
; [15:13:15.182] Sending:
(define-fun s20 () Int (+ s4 s19))
; [15:13:15.183] Received: success
; [15:13:15.185] Sending:
(define-fun s21 () Bool (= s5 s20))
; [15:13:15.187] Received: success
; [15:13:15.188] Sending:
(define-fun s22 () Bool (and s18 s21))
; [15:13:15.190] Received: success
; [15:13:15.192] Sending:
(define-fun s23 () Bool (= s3 s6))
; [15:13:15.194] Received: success
; [15:13:15.195] Sending:
(define-fun s24 () Bool (and s22 s23))
; [15:13:15.197] Received: success
; [15:13:15.199] Sending:
(define-fun s25 () Bool (<= s9 s4))
; [15:13:15.200] Received: success
; [15:13:15.202] Sending:
(define-fun s26 () Bool (and s24 s25))
; [15:13:15.204] Received: success
; [15:13:15.206] Sending:
(define-fun s27 () Bool (and s11 s26))
; [15:13:15.207] Received: success
; [15:13:15.209] Sending:
(define-fun s28 () Bool (<= s9 s3))
; [15:13:15.211] Received: success
; [15:13:15.212] Sending:
(define-fun s29 () Bool (and s27 s28))
; [15:13:15.214] Received: success
; [15:13:15.216] Sending:
(define-fun s30 () Bool (<= s9 s2))
; [15:13:15.217] Received: success
; [15:13:15.219] Sending:
(define-fun s31 () Int (+ s0 s3))
; [15:13:15.220] Received: success
; [15:13:15.222] Sending:
(define-fun s32 () Int (- s2))
; [15:13:15.226] Received: success
; [15:13:15.227] Sending:
(define-fun s33 () Bool (<= s13 s32))
; [15:13:15.229] Received: success
; [15:13:15.231] Sending:
(define-fun s34 () Int (+ s2 s15))
; [15:13:15.232] Received: success
; [15:13:15.234] Sending:
(define-fun s35 () Int (ite s33 s2 s34))
; [15:13:15.236] Received: success
; [15:13:15.238] Sending:
(define-fun s36 () Int (+ s31 s35))
; [15:13:15.239] Received: success
; [15:13:15.241] Sending:
(define-fun s37 () Bool (<= s9 s36))
; [15:13:15.243] Received: success
; [15:13:15.245] Sending:
(define-fun s38 () Bool (and s25 s37))
; [15:13:15.246] Received: success
; [15:13:15.248] Sending:
(define-fun s39 () Bool (and s30 s38))
; [15:13:15.249] Received: success
; [15:13:15.251] Sending:
(define-fun s40 () Bool (<= s9 s6))
; [15:13:15.253] Received: success
; [15:13:15.254] Sending:
(define-fun s41 () Bool (<= s6 s1))
; [15:13:15.256] Received: success
; [15:13:15.258] Sending:
(define-fun s42 () Bool (< s9 s5))
; [15:13:15.260] Received: success
; [15:13:15.261] Sending:
(define-fun s43 () Bool (<= s1 s36))
; [15:13:15.263] Received: success
; [15:13:15.265] Sending:
(define-fun s44 () Bool (distinct s5 s9))
; [15:13:15.266] Received: success
; [15:13:15.268] Sending:
(define-fun s45 () Bool (and s43 s44))
; [15:13:15.270] Received: success
; [15:13:15.272] Sending:
(define-fun s46 () Bool (and s42 s45))
; [15:13:15.273] Received: success
; [15:13:15.275] Sending:
(define-fun s47 () Bool (and s41 s46))
; [15:13:15.277] Received: success
; [15:13:15.279] Sending:
(define-fun s48 () Bool (and s40 s47))
; [15:13:15.281] Received: success
; [15:13:15.282] Sending:
(define-fun s49 () Bool (and s39 s48))
; [15:13:15.284] Received: success
; [15:13:15.286] Sending:
(define-fun s50 () Bool (<= s9 s7))
; [15:13:15.288] Received: success
; [15:13:15.289] Sending:
(define-fun s51 () Bool (= s5 s9))
; [15:13:15.291] Received: success
; [15:13:15.293] Sending:
(define-fun s52 () Int (- s6))
; [15:13:15.294] Received: success
; [15:13:15.296] Sending:
(define-fun s53 () Int (+ s1 s52))
; [15:13:15.298] Received: success
; [15:13:15.299] Sending:
(define-fun s54 () Int (+ s5 s53))
; [15:13:15.301] Received: success
; [15:13:15.303] Sending:
(define-fun s55 () Int (+ s13 s54))
; [15:13:15.305] Received: success
; [15:13:15.306] Sending:
(define-fun s56 () Int (mod s55 s5))
; [15:13:15.308] Received: success
; [15:13:15.310] Sending:
(define-fun s57 () Int (ite s51 s55 s56))
; [15:13:15.311] Received: success
; [15:13:15.313] Sending:
(define-fun s58 () Bool (>= s55 s9))
; [15:13:15.315] Received: success
; [15:13:15.317] Sending:
(define-fun s59 () Bool (= s9 s57))
; [15:13:15.318] Received: success
; [15:13:15.320] Sending:
(define-fun s60 () Bool (or s58 s59))
; [15:13:15.321] Received: success
; [15:13:15.323] Sending:
(define-fun s61 () Bool (> s5 s9))
; [15:13:15.325] Received: success
; [15:13:15.326] Sending:
(define-fun s62 () Int (ite s61 s19 s13))
; [15:13:15.328] Received: success
; [15:13:15.330] Sending:
(define-fun s63 () Int (ite s60 s9 s62))
; [15:13:15.332] Received: success
; [15:13:15.334] Sending:
(define-fun s64 () Int (* s5 s63))
; [15:13:15.335] Received: success
; [15:13:15.337] Sending:
(define-fun s65 () Int (- s57 s64))
; [15:13:15.339] Received: success
; [15:13:15.340] Sending:
(define-fun s66 () Int (ite s51 s55 s65))
; [15:13:15.342] Received: success
; [15:13:15.344] Sending:
(define-fun s67 () Bool (> s66 s9))
; [15:13:15.346] Received: success
; [15:13:15.348] Sending:
(define-fun s68 () Bool (< s66 s9))
; [15:13:15.349] Received: success
; [15:13:15.351] Sending:
(define-fun s69 () Int (ite s68 s13 s66))
; [15:13:15.353] Received: success
; [15:13:15.354] Sending:
(define-fun s70 () Int (ite s67 s19 s69))
; [15:13:15.356] Received: success
; [15:13:15.358] Sending:
(define-fun s71 () Bool (< s5 s9))
; [15:13:15.360] Received: success
; [15:13:15.362] Sending:
(define-fun s72 () Int (ite s71 s13 s5))
; [15:13:15.363] Received: success
; [15:13:15.365] Sending:
(define-fun s73 () Int (ite s61 s19 s72))
; [15:13:15.367] Received: success
; [15:13:15.369] Sending:
(define-fun s74 () Int (- s73))
; [15:13:15.371] Received: success
; [15:13:15.373] Sending:
(define-fun s75 () Bool (= s70 s74))
; [15:13:15.374] Received: success
; [15:13:15.376] Sending:
(define-fun s76 () Int (div s55 s5))
; [15:13:15.378] Received: success
; [15:13:15.380] Sending:
(define-fun s77 () Int (ite s51 s9 s76))
; [15:13:15.382] Received: success
; [15:13:15.384] Sending:
(define-fun s78 () Int (+ s63 s77))
; [15:13:15.386] Received: success
; [15:13:15.388] Sending:
(define-fun s79 () Int (ite s51 s9 s78))
; [15:13:15.389] Received: success
; [15:13:15.391] Sending:
(define-fun s80 () Int (- s79 s19))
; [15:13:15.393] Received: success
; [15:13:15.395] Sending:
(define-fun s81 () Int (ite s75 s80 s79))
; [15:13:15.396] Received: success
; [15:13:15.398] Sending:
(define-fun s82 () Int (ite s51 s9 s81))
; [15:13:15.400] Received: success
; [15:13:15.402] Sending:
(define-fun s83 () Bool (< s7 s82))
; [15:13:15.404] Received: success
; [15:13:15.405] Sending:
(define-fun s84 () Bool (and s50 s83))
; [15:13:15.407] Received: success
; [15:13:15.409] Sending:
(define-fun s85 () Int (* s5 s7))
; [15:13:15.411] Received: success
; [15:13:15.413] Sending:
(define-fun s86 () Int (+ s6 s85))
; [15:13:15.415] Received: success
; [15:13:15.417] Sending:
(define-fun s87 () Bool (<= s9 s86))
; [15:13:15.419] Received: success
; [15:13:15.420] Sending:
(define-fun s88 () Bool (< s86 s36))
; [15:13:15.422] Received: success
; [15:13:15.424] Sending:
(define-fun s89 () Bool (and s87 s88))
; [15:13:15.426] Received: success
; [15:13:15.427] Sending:
(define-fun s90 () Bool (distinct s4 s13))
; [15:13:15.429] Received: success
; [15:13:15.430] Sending:
(define-fun s91 () Bool (< s86 s3))
; [15:13:15.432] Received: success
; [15:13:15.434] Sending:
(define-fun s92 () Int (+ s3 s35))
; [15:13:15.436] Received: success
; [15:13:15.438] Sending:
(define-fun s93 () Bool (<= s92 s86))
; [15:13:15.439] Received: success
; [15:13:15.441] Sending:
(define-fun s94 () Bool (= s9 s20))
; [15:13:15.443] Received: success
; [15:13:15.444] Sending:
(define-fun s95 () Int (- s3))
; [15:13:15.446] Received: success
; [15:13:15.452] Sending:
(define-fun s96 () Int (+ s86 s95))
; [15:13:15.454] Received: success
; [15:13:15.455] Sending:
(define-fun s97 () Int (mod s96 s20))
; [15:13:15.457] Received: success
; [15:13:15.458] Sending:
(define-fun s98 () Int (ite s94 s96 s97))
; [15:13:15.460] Received: success
; [15:13:15.462] Sending:
(define-fun s99 () Bool (>= s96 s9))
; [15:13:15.463] Received: success
; [15:13:15.465] Sending:
(define-fun s100 () Bool (= s9 s98))
; [15:13:15.467] Received: success
; [15:13:15.468] Sending:
(define-fun s101 () Bool (or s99 s100))
; [15:13:15.470] Received: success
; [15:13:15.472] Sending:
(define-fun s102 () Bool (> s20 s9))
; [15:13:15.473] Received: success
; [15:13:15.475] Sending:
(define-fun s103 () Int (ite s102 s19 s13))
; [15:13:15.477] Received: success
; [15:13:15.478] Sending:
(define-fun s104 () Int (ite s101 s9 s103))
; [15:13:15.480] Received: success
; [15:13:15.482] Sending:
(define-fun s105 () Int (* s20 s104))
; [15:13:15.484] Received: success
; [15:13:15.485] Sending:
(define-fun s106 () Int (- s98 s105))
; [15:13:15.487] Received: success
; [15:13:15.489] Sending:
(define-fun s107 () Int (ite s94 s96 s106))
; [15:13:15.491] Received: success
; [15:13:15.492] Sending:
(define-fun s108 () Bool (> s107 s9))
; [15:13:15.494] Received: success
; [15:13:15.496] Sending:
(define-fun s109 () Bool (< s107 s9))
; [15:13:15.498] Received: success
; [15:13:15.499] Sending:
(define-fun s110 () Int (ite s109 s13 s107))
; [15:13:15.501] Received: success
; [15:13:15.503] Sending:
(define-fun s111 () Int (ite s108 s19 s110))
; [15:13:15.505] Received: success
; [15:13:15.507] Sending:
(define-fun s112 () Bool (< s20 s9))
; [15:13:15.508] Received: success
; [15:13:15.510] Sending:
(define-fun s113 () Int (ite s112 s13 s20))
; [15:13:15.512] Received: success
; [15:13:15.513] Sending:
(define-fun s114 () Int (ite s102 s19 s113))
; [15:13:15.515] Received: success
; [15:13:15.517] Sending:
(define-fun s115 () Int (- s114))
; [15:13:15.519] Received: success
; [15:13:15.520] Sending:
(define-fun s116 () Bool (= s111 s115))
; [15:13:15.522] Received: success
; [15:13:15.524] Sending:
(define-fun s117 () Int (+ s20 s107))
; [15:13:15.526] Received: success
; [15:13:15.527] Sending:
(define-fun s118 () Int (ite s116 s117 s107))
; [15:13:15.529] Received: success
; [15:13:15.531] Sending:
(define-fun s119 () Int (ite s94 s96 s118))
; [15:13:15.532] Received: success
; [15:13:15.534] Sending:
(define-fun s120 () Bool (distinct s9 s119))
; [15:13:15.536] Received: success
; [15:13:15.538] Sending:
(define-fun s121 () Bool (or s93 s120))
; [15:13:15.539] Received: success
; [15:13:15.541] Sending:
(define-fun s122 () Bool (or s91 s121))
; [15:13:15.543] Received: success
; [15:13:15.544] Sending:
(define-fun s123 () Int (div s96 s20))
; [15:13:15.546] Received: success
; [15:13:15.547] Sending:
(define-fun s124 () Int (ite s94 s9 s123))
; [15:13:15.549] Received: success
; [15:13:15.551] Sending:
(define-fun s125 () Int (+ s104 s124))
; [15:13:15.552] Received: success
; [15:13:15.554] Sending:
(define-fun s126 () Int (ite s94 s9 s125))
; [15:13:15.556] Received: success
; [15:13:15.557] Sending:
(define-fun s127 () Int (- s126 s19))
; [15:13:15.559] Received: success
; [15:13:15.561] Sending:
(define-fun s128 () Int (ite s116 s127 s126))
; [15:13:15.562] Received: success
; [15:13:15.564] Sending:
(define-fun s129 () Int (ite s94 s9 s128))
; [15:13:15.565] Received: success
; [15:13:15.567] Sending:
(define-fun s130 () Bool (<= s9 s129))
; [15:13:15.569] Received: success
; [15:13:15.571] Sending:
(define-fun s131 () Bool (< s129 s2))
; [15:13:15.572] Received: success
; [15:13:15.574] Sending:
(define-fun s132 () Bool (and s130 s131))
; [15:13:15.576] Received: success
; [15:13:15.577] Sending:
(define-fun s133 () Bool (or s122 s132))
; [15:13:15.579] Received: success
; [15:13:15.581] Sending:
(define-fun s134 () Bool (and s90 s133))
; [15:13:15.582] Received: success
; [15:13:15.584] Sending:
(define-fun s135 () Bool (and s89 s134))
; [15:13:15.586] Received: success
; [15:13:15.587] Sending:
(define-fun s136 () Bool (and s84 s135))
; [15:13:15.589] Received: success
; [15:13:15.591] Sending:
(define-fun s137 () Bool (< s7 s2))
; [15:13:15.593] Received: success
; [15:13:15.594] Sending:
(define-fun s138 () Bool (and s50 s137))
; [15:13:15.596] Received: success
; [15:13:15.598] Sending:
(define-fun s139 () Bool (= s2 s82))
; [15:13:15.600] Received: success
; [15:13:15.601] Sending:
(define-fun s140 () Bool (tfunc2_80 s129))
; [15:13:15.603] Received: success
; [15:13:15.605] Sending:
(define-fun s141 () Bool (ite s122 s8 s140))
; [15:13:15.606] Received: success
; [15:13:15.608] Sending:
(define-fun s142 () Bool (tfunc2_80 s7))
; [15:13:15.610] Received: success
; [15:13:15.612] Sending:
(define-fun s143 () Bool (= s141 s142))
; [15:13:15.613] Received: success
; [15:13:15.615] Sending:
(define-fun s144 () Bool (and s139 s143))
; [15:13:15.617] Received: success
; [15:13:15.619] Sending:
(define-fun s145 () Bool (and s138 s144))
; [15:13:15.620] Received: success
; [15:13:15.622] Sending:
(define-fun s146 () Bool (and s136 s145))
; [15:13:15.624] Received: success
; [15:13:15.625] Sending:
(define-fun s147 () Bool (and s30 s146))
; [15:13:15.627] Received: success
; [15:13:15.629] Sending:
(define-fun s148 () Bool (and s49 s147))
; [15:13:15.631] Received: success
; [15:13:15.632] Sending:
(define-fun s149 () Bool (and s29 s148))
; [15:13:15.634] Received: success
; [15:13:15.636] Sending:
(assert s149)
; [15:13:15.637] Received: success
; [15:13:15.639] Sending:
(check-sat)

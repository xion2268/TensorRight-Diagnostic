;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 15:11:07.880177795 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /home/danda/tools/cvc5-poly-install/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [15:11:07.882] [Timeout: 5s] Sending:
(set-option :print-success true)
; [15:11:07.883] Received: success
; [15:11:07.885] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [15:11:07.887] Received: success
; [15:11:07.888] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [15:11:07.890] Received: success
; [15:11:07.891] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [15:11:07.893] Received: success
; [15:11:07.895] Sending:
(set-logic ALL) ; external query, using all logics.
; [15:11:07.897] Received: success
; [15:11:07.899] Sending:
(declare-fun s0 () Int)
; [15:11:07.900] Received: success
; [15:11:07.902] Sending:
(declare-fun s1 () Int)
; [15:11:07.903] Received: success
; [15:11:07.905] Sending:
(declare-fun s2 () Int)
; [15:11:07.907] Received: success
; [15:11:07.908] Sending:
(declare-fun s3 () Int)
; [15:11:07.910] Received: success
; [15:11:07.912] Sending:
(declare-fun s4 () Int)
; [15:11:07.914] Received: success
; [15:11:07.915] Sending:
(declare-fun s5 () Int)
; [15:11:07.917] Received: success
; [15:11:07.919] Sending:
(declare-fun s6 () Int)
; [15:11:07.921] Received: success
; [15:11:07.923] Sending:
(declare-fun s7 () Int)
; [15:11:07.925] Received: success
; [15:11:07.926] Sending:
(declare-fun s8 () Real)
; [15:11:07.928] Received: success
; [15:11:07.930] Sending:
(define-fun s9 () Int 0)
; [15:11:07.933] Received: success
; [15:11:07.935] Sending:
(declare-fun tfunc2_83 (Int) Real)
; [15:11:07.936] Received: success
; [15:11:07.938] Sending:
(define-fun s10 () Real (tfunc2_83 s9))
; [15:11:07.940] Received: success
; [15:11:07.942] Sending:
(define-fun s11 () Int 1)
; [15:11:07.944] Received: success
; [15:11:07.945] Sending:
(define-fun s16 () Int (- 1))
; [15:11:07.947] Received: success
; [15:11:07.949] Sending:
(define-fun s12 () Bool (<= s11 s0))
; [15:11:07.950] Received: success
; [15:11:07.952] Sending:
(define-fun s13 () Bool (<= s9 s1))
; [15:11:07.954] Received: success
; [15:11:07.956] Sending:
(define-fun s14 () Bool (and s12 s13))
; [15:11:07.957] Received: success
; [15:11:07.959] Sending:
(define-fun s15 () Int (+ s0 s3))
; [15:11:07.961] Received: success
; [15:11:07.962] Sending:
(define-fun s17 () Int (+ s0 s16))
; [15:11:07.964] Received: success
; [15:11:07.966] Sending:
(define-fun s18 () Int (* s4 s17))
; [15:11:07.967] Received: success
; [15:11:07.969] Sending:
(define-fun s19 () Int (+ s15 s18))
; [15:11:07.971] Received: success
; [15:11:07.972] Sending:
(define-fun s20 () Bool (= s2 s19))
; [15:11:07.974] Received: success
; [15:11:07.976] Sending:
(define-fun s21 () Bool (and s14 s20))
; [15:11:07.977] Received: success
; [15:11:07.979] Sending:
(define-fun s22 () Int (+ s4 s11))
; [15:11:07.981] Received: success
; [15:11:07.983] Sending:
(define-fun s23 () Bool (= s5 s22))
; [15:11:07.984] Received: success
; [15:11:07.986] Sending:
(define-fun s24 () Bool (and s21 s23))
; [15:11:07.988] Received: success
; [15:11:07.989] Sending:
(define-fun s25 () Bool (= s3 s6))
; [15:11:07.991] Received: success
; [15:11:07.993] Sending:
(define-fun s26 () Bool (and s24 s25))
; [15:11:07.995] Received: success
; [15:11:07.996] Sending:
(define-fun s27 () Bool (<= s9 s4))
; [15:11:07.998] Received: success
; [15:11:08.000] Sending:
(define-fun s28 () Bool (and s26 s27))
; [15:11:08.001] Received: success
; [15:11:08.003] Sending:
(define-fun s29 () Bool (and s13 s28))
; [15:11:08.005] Received: success
; [15:11:08.006] Sending:
(define-fun s30 () Bool (<= s9 s3))
; [15:11:08.008] Received: success
; [15:11:08.010] Sending:
(define-fun s31 () Bool (and s29 s30))
; [15:11:08.011] Received: success
; [15:11:08.013] Sending:
(define-fun s32 () Bool (<= s9 s0))
; [15:11:08.015] Received: success
; [15:11:08.017] Sending:
(define-fun s33 () Int (+ s1 s3))
; [15:11:08.018] Received: success
; [15:11:08.020] Sending:
(define-fun s34 () Int (- s0))
; [15:11:08.021] Received: success
; [15:11:08.023] Sending:
(define-fun s35 () Bool (<= s16 s34))
; [15:11:08.025] Received: success
; [15:11:08.026] Sending:
(define-fun s36 () Int (+ s0 s18))
; [15:11:08.028] Received: success
; [15:11:08.030] Sending:
(define-fun s37 () Int (ite s35 s0 s36))
; [15:11:08.032] Received: success
; [15:11:08.033] Sending:
(define-fun s38 () Int (+ s33 s37))
; [15:11:08.035] Received: success
; [15:11:08.037] Sending:
(define-fun s39 () Bool (<= s9 s38))
; [15:11:08.038] Received: success
; [15:11:08.040] Sending:
(define-fun s40 () Bool (and s27 s39))
; [15:11:08.042] Received: success
; [15:11:08.043] Sending:
(define-fun s41 () Bool (and s32 s40))
; [15:11:08.047] Received: success
; [15:11:08.049] Sending:
(define-fun s42 () Bool (<= s9 s6))
; [15:11:08.051] Received: success
; [15:11:08.053] Sending:
(define-fun s43 () Bool (<= s6 s2))
; [15:11:08.054] Received: success
; [15:11:08.056] Sending:
(define-fun s44 () Bool (< s9 s5))
; [15:11:08.057] Received: success
; [15:11:08.059] Sending:
(define-fun s45 () Bool (<= s2 s38))
; [15:11:08.061] Received: success
; [15:11:08.062] Sending:
(define-fun s46 () Bool (distinct s5 s9))
; [15:11:08.064] Received: success
; [15:11:08.065] Sending:
(define-fun s47 () Bool (and s45 s46))
; [15:11:08.067] Received: success
; [15:11:08.069] Sending:
(define-fun s48 () Bool (and s44 s47))
; [15:11:08.071] Received: success
; [15:11:08.072] Sending:
(define-fun s49 () Bool (and s43 s48))
; [15:11:08.074] Received: success
; [15:11:08.076] Sending:
(define-fun s50 () Bool (and s42 s49))
; [15:11:08.078] Received: success
; [15:11:08.079] Sending:
(define-fun s51 () Bool (and s41 s50))
; [15:11:08.081] Received: success
; [15:11:08.082] Sending:
(define-fun s52 () Bool (and s31 s51))
; [15:11:08.084] Received: success
; [15:11:08.086] Sending:
(define-fun s53 () Bool (<= s9 s7))
; [15:11:08.088] Received: success
; [15:11:08.089] Sending:
(define-fun s54 () Bool (= s5 s9))
; [15:11:08.091] Received: success
; [15:11:08.093] Sending:
(define-fun s55 () Int (- s6))
; [15:11:08.094] Received: success
; [15:11:08.096] Sending:
(define-fun s56 () Int (+ s2 s55))
; [15:11:08.098] Received: success
; [15:11:08.100] Sending:
(define-fun s57 () Int (+ s5 s56))
; [15:11:08.102] Received: success
; [15:11:08.103] Sending:
(define-fun s58 () Int (+ s16 s57))
; [15:11:08.105] Received: success
; [15:11:08.107] Sending:
(define-fun s59 () Int (mod s58 s5))
; [15:11:08.109] Received: success
; [15:11:08.111] Sending:
(define-fun s60 () Int (ite s54 s58 s59))
; [15:11:08.112] Received: success
; [15:11:08.114] Sending:
(define-fun s61 () Bool (>= s58 s9))
; [15:11:08.116] Received: success
; [15:11:08.118] Sending:
(define-fun s62 () Bool (= s9 s60))
; [15:11:08.119] Received: success
; [15:11:08.121] Sending:
(define-fun s63 () Bool (or s61 s62))
; [15:11:08.123] Received: success
; [15:11:08.124] Sending:
(define-fun s64 () Bool (> s5 s9))
; [15:11:08.126] Received: success
; [15:11:08.128] Sending:
(define-fun s65 () Int (ite s64 s11 s16))
; [15:11:08.129] Received: success
; [15:11:08.131] Sending:
(define-fun s66 () Int (ite s63 s9 s65))
; [15:11:08.133] Received: success
; [15:11:08.134] Sending:
(define-fun s67 () Int (* s5 s66))
; [15:11:08.136] Received: success
; [15:11:08.137] Sending:
(define-fun s68 () Int (- s60 s67))
; [15:11:08.139] Received: success
; [15:11:08.141] Sending:
(define-fun s69 () Int (ite s54 s58 s68))
; [15:11:08.142] Received: success
; [15:11:08.144] Sending:
(define-fun s70 () Bool (> s69 s9))
; [15:11:08.146] Received: success
; [15:11:08.147] Sending:
(define-fun s71 () Bool (< s69 s9))
; [15:11:08.149] Received: success
; [15:11:08.151] Sending:
(define-fun s72 () Int (ite s71 s16 s69))
; [15:11:08.152] Received: success
; [15:11:08.154] Sending:
(define-fun s73 () Int (ite s70 s11 s72))
; [15:11:08.156] Received: success
; [15:11:08.157] Sending:
(define-fun s74 () Bool (< s5 s9))
; [15:11:08.159] Received: success
; [15:11:08.161] Sending:
(define-fun s75 () Int (ite s74 s16 s5))
; [15:11:08.162] Received: success
; [15:11:08.164] Sending:
(define-fun s76 () Int (ite s64 s11 s75))
; [15:11:08.165] Received: success
; [15:11:08.167] Sending:
(define-fun s77 () Int (- s76))
; [15:11:08.169] Received: success
; [15:11:08.170] Sending:
(define-fun s78 () Bool (= s73 s77))
; [15:11:08.172] Received: success
; [15:11:08.174] Sending:
(define-fun s79 () Int (div s58 s5))
; [15:11:08.175] Received: success
; [15:11:08.177] Sending:
(define-fun s80 () Int (ite s54 s9 s79))
; [15:11:08.179] Received: success
; [15:11:08.181] Sending:
(define-fun s81 () Int (+ s66 s80))
; [15:11:08.182] Received: success
; [15:11:08.184] Sending:
(define-fun s82 () Int (ite s54 s9 s81))
; [15:11:08.186] Received: success
; [15:11:08.188] Sending:
(define-fun s83 () Int (- s82 s11))
; [15:11:08.189] Received: success
; [15:11:08.191] Sending:
(define-fun s84 () Int (ite s78 s83 s82))
; [15:11:08.193] Received: success
; [15:11:08.195] Sending:
(define-fun s85 () Int (ite s54 s9 s84))
; [15:11:08.196] Received: success
; [15:11:08.198] Sending:
(define-fun s86 () Bool (< s7 s85))
; [15:11:08.200] Received: success
; [15:11:08.202] Sending:
(define-fun s87 () Bool (and s53 s86))
; [15:11:08.203] Received: success
; [15:11:08.205] Sending:
(define-fun s88 () Int (* s5 s7))
; [15:11:08.207] Received: success
; [15:11:08.208] Sending:
(define-fun s89 () Int (+ s6 s88))
; [15:11:08.210] Received: success
; [15:11:08.212] Sending:
(define-fun s90 () Bool (<= s9 s89))
; [15:11:08.213] Received: success
; [15:11:08.215] Sending:
(define-fun s91 () Bool (< s89 s38))
; [15:11:08.217] Received: success
; [15:11:08.219] Sending:
(define-fun s92 () Bool (and s90 s91))
; [15:11:08.221] Received: success
; [15:11:08.223] Sending:
(define-fun s93 () Bool (distinct s4 s16))
; [15:11:08.224] Received: success
; [15:11:08.226] Sending:
(define-fun s94 () Bool (< s89 s3))
; [15:11:08.228] Received: success
; [15:11:08.229] Sending:
(define-fun s95 () Int (+ s3 s37))
; [15:11:08.231] Received: success
; [15:11:08.233] Sending:
(define-fun s96 () Bool (<= s95 s89))
; [15:11:08.234] Received: success
; [15:11:08.236] Sending:
(define-fun s97 () Bool (= s9 s22))
; [15:11:08.238] Received: success
; [15:11:08.239] Sending:
(define-fun s98 () Int (- s3))
; [15:11:08.241] Received: success
; [15:11:08.243] Sending:
(define-fun s99 () Int (+ s89 s98))
; [15:11:08.244] Received: success
; [15:11:08.246] Sending:
(define-fun s100 () Int (mod s99 s22))
; [15:11:08.248] Received: success
; [15:11:08.249] Sending:
(define-fun s101 () Int (ite s97 s99 s100))
; [15:11:08.251] Received: success
; [15:11:08.253] Sending:
(define-fun s102 () Bool (>= s99 s9))
; [15:11:08.254] Received: success
; [15:11:08.256] Sending:
(define-fun s103 () Bool (= s9 s101))
; [15:11:08.258] Received: success
; [15:11:08.259] Sending:
(define-fun s104 () Bool (or s102 s103))
; [15:11:08.261] Received: success
; [15:11:08.266] Sending:
(define-fun s105 () Bool (> s22 s9))
; [15:11:08.268] Received: success
; [15:11:08.270] Sending:
(define-fun s106 () Int (ite s105 s11 s16))
; [15:11:08.272] Received: success
; [15:11:08.273] Sending:
(define-fun s107 () Int (ite s104 s9 s106))
; [15:11:08.275] Received: success
; [15:11:08.277] Sending:
(define-fun s108 () Int (* s22 s107))
; [15:11:08.278] Received: success
; [15:11:08.280] Sending:
(define-fun s109 () Int (- s101 s108))
; [15:11:08.282] Received: success
; [15:11:08.284] Sending:
(define-fun s110 () Int (ite s97 s99 s109))
; [15:11:08.286] Received: success
; [15:11:08.287] Sending:
(define-fun s111 () Bool (> s110 s9))
; [15:11:08.289] Received: success
; [15:11:08.291] Sending:
(define-fun s112 () Bool (< s110 s9))
; [15:11:08.292] Received: success
; [15:11:08.294] Sending:
(define-fun s113 () Int (ite s112 s16 s110))
; [15:11:08.296] Received: success
; [15:11:08.298] Sending:
(define-fun s114 () Int (ite s111 s11 s113))
; [15:11:08.300] Received: success
; [15:11:08.301] Sending:
(define-fun s115 () Bool (< s22 s9))
; [15:11:08.303] Received: success
; [15:11:08.305] Sending:
(define-fun s116 () Int (ite s115 s16 s22))
; [15:11:08.307] Received: success
; [15:11:08.309] Sending:
(define-fun s117 () Int (ite s105 s11 s116))
; [15:11:08.310] Received: success
; [15:11:08.312] Sending:
(define-fun s118 () Int (- s117))
; [15:11:08.314] Received: success
; [15:11:08.316] Sending:
(define-fun s119 () Bool (= s114 s118))
; [15:11:08.317] Received: success
; [15:11:08.319] Sending:
(define-fun s120 () Int (+ s22 s110))
; [15:11:08.321] Received: success
; [15:11:08.323] Sending:
(define-fun s121 () Int (ite s119 s120 s110))
; [15:11:08.324] Received: success
; [15:11:08.326] Sending:
(define-fun s122 () Int (ite s97 s99 s121))
; [15:11:08.328] Received: success
; [15:11:08.330] Sending:
(define-fun s123 () Bool (distinct s9 s122))
; [15:11:08.331] Received: success
; [15:11:08.333] Sending:
(define-fun s124 () Bool (or s96 s123))
; [15:11:08.335] Received: success
; [15:11:08.337] Sending:
(define-fun s125 () Bool (or s94 s124))
; [15:11:08.338] Received: success
; [15:11:08.340] Sending:
(define-fun s126 () Int (div s99 s22))
; [15:11:08.342] Received: success
; [15:11:08.344] Sending:
(define-fun s127 () Int (ite s97 s9 s126))
; [15:11:08.345] Received: success
; [15:11:08.347] Sending:
(define-fun s128 () Int (+ s107 s127))
; [15:11:08.349] Received: success
; [15:11:08.351] Sending:
(define-fun s129 () Int (ite s97 s9 s128))
; [15:11:08.352] Received: success
; [15:11:08.354] Sending:
(define-fun s130 () Int (- s129 s11))
; [15:11:08.356] Received: success
; [15:11:08.357] Sending:
(define-fun s131 () Int (ite s119 s130 s129))
; [15:11:08.359] Received: success
; [15:11:08.361] Sending:
(define-fun s132 () Int (ite s97 s9 s131))
; [15:11:08.362] Received: success
; [15:11:08.364] Sending:
(define-fun s133 () Bool (<= s9 s132))
; [15:11:08.366] Received: success
; [15:11:08.368] Sending:
(define-fun s134 () Bool (< s132 s0))
; [15:11:08.369] Received: success
; [15:11:08.371] Sending:
(define-fun s135 () Bool (and s133 s134))
; [15:11:08.372] Received: success
; [15:11:08.374] Sending:
(define-fun s136 () Bool (or s125 s135))
; [15:11:08.376] Received: success
; [15:11:08.377] Sending:
(define-fun s137 () Bool (and s93 s136))
; [15:11:08.379] Received: success
; [15:11:08.381] Sending:
(define-fun s138 () Bool (and s92 s137))
; [15:11:08.383] Received: success
; [15:11:08.384] Sending:
(define-fun s139 () Bool (and s87 s138))
; [15:11:08.386] Received: success
; [15:11:08.388] Sending:
(define-fun s140 () Bool (< s7 s0))
; [15:11:08.390] Received: success
; [15:11:08.391] Sending:
(define-fun s141 () Bool (and s53 s140))
; [15:11:08.393] Received: success
; [15:11:08.395] Sending:
(define-fun s142 () Bool (= s0 s85))
; [15:11:08.397] Received: success
; [15:11:08.398] Sending:
(define-fun s143 () Real (tfunc2_83 s132))
; [15:11:08.400] Received: success
; [15:11:08.402] Sending:
(define-fun s144 () Real (ite s125 s8 s143))
; [15:11:08.403] Received: success
; [15:11:08.405] Sending:
(define-fun s145 () Real (tfunc2_83 s7))
; [15:11:08.407] Received: success
; [15:11:08.409] Sending:
(define-fun s146 () Bool (= s144 s145))
; [15:11:08.410] Received: success
; [15:11:08.412] Sending:
(define-fun s147 () Bool (and s142 s146))
; [15:11:08.414] Received: success
; [15:11:08.416] Sending:
(define-fun s148 () Bool (and s141 s147))
; [15:11:08.417] Received: success
; [15:11:08.419] Sending:
(define-fun s149 () Bool (and s32 s148))
; [15:11:08.421] Received: success
; [15:11:08.422] Sending:
(define-fun s150 () Bool (not s149))
; [15:11:08.424] Received: success
; [15:11:08.426] Sending:
(define-fun s151 () Bool (and s139 s150))
; [15:11:08.427] Received: success
; [15:11:08.429] Sending:
(define-fun s152 () Bool (and s52 s151))
; [15:11:08.431] Received: success
; [15:11:08.433] Sending:
(assert s152)
; [15:11:08.434] Received: success
; [15:11:08.436] Sending:
(check-sat)
; [15:11:08.496] Received: unsat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Finished at 2026-05-16 15:11:08.502316205 CDT
;;;
;;; Exit code: ExitSuccess
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

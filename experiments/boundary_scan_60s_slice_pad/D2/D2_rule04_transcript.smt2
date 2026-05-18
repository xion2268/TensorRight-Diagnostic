;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 15:11:43.391464216 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /home/danda/tools/cvc5-poly-install/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [15:11:43.394] [Timeout: 5s] Sending:
(set-option :print-success true)
; [15:11:43.396] Received: success
; [15:11:43.398] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [15:11:43.399] Received: success
; [15:11:43.401] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [15:11:43.403] Received: success
; [15:11:43.405] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [15:11:43.406] Received: success
; [15:11:43.408] Sending:
(set-logic ALL) ; external query, using all logics.
; [15:11:43.410] Received: success
; [15:11:43.412] Sending:
(declare-fun s0 () Int)
; [15:11:43.414] Received: success
; [15:11:43.416] Sending:
(declare-fun s1 () Int)
; [15:11:43.417] Received: success
; [15:11:43.419] Sending:
(declare-fun s2 () Int)
; [15:11:43.421] Received: success
; [15:11:43.423] Sending:
(declare-fun s3 () Int)
; [15:11:43.425] Received: success
; [15:11:43.427] Sending:
(declare-fun s4 () Int)
; [15:11:43.429] Received: success
; [15:11:43.431] Sending:
(declare-fun s5 () Int)
; [15:11:43.432] Received: success
; [15:11:43.434] Sending:
(declare-fun s6 () Int)
; [15:11:43.436] Received: success
; [15:11:43.438] Sending:
(declare-fun s7 () Int)
; [15:11:43.439] Received: success
; [15:11:43.441] Sending:
(declare-fun s8 () Bool)
; [15:11:43.443] Received: success
; [15:11:43.445] Sending:
(define-fun s9 () Int 0)
; [15:11:43.447] Received: success
; [15:11:43.449] Sending:
(declare-fun tfunc2_81 (Int) Bool)
; [15:11:43.451] Received: success
; [15:11:43.452] Sending:
(define-fun s10 () Bool (tfunc2_81 s9))
; [15:11:43.454] Received: success
; [15:11:43.456] Sending:
(define-fun s15 () Int (- 1))
; [15:11:43.457] Received: success
; [15:11:43.459] Sending:
(define-fun s21 () Int 1)
; [15:11:43.461] Received: success
; [15:11:43.462] Sending:
(define-fun s11 () Bool (<= s9 s0))
; [15:11:43.464] Received: success
; [15:11:43.466] Sending:
(define-fun s12 () Bool (<= s9 s1))
; [15:11:43.467] Received: success
; [15:11:43.469] Sending:
(define-fun s13 () Bool (and s11 s12))
; [15:11:43.471] Received: success
; [15:11:43.473] Sending:
(define-fun s14 () Int (+ s0 s3))
; [15:11:43.474] Received: success
; [15:11:43.476] Sending:
(define-fun s16 () Int (+ s0 s15))
; [15:11:43.477] Received: success
; [15:11:43.479] Sending:
(define-fun s17 () Int (* s4 s16))
; [15:11:43.481] Received: success
; [15:11:43.483] Sending:
(define-fun s18 () Int (+ s14 s17))
; [15:11:43.484] Received: success
; [15:11:43.486] Sending:
(define-fun s19 () Bool (= s2 s18))
; [15:11:43.488] Received: success
; [15:11:43.490] Sending:
(define-fun s20 () Bool (and s13 s19))
; [15:11:43.491] Received: success
; [15:11:43.493] Sending:
(define-fun s22 () Int (+ s4 s21))
; [15:11:43.494] Received: success
; [15:11:43.496] Sending:
(define-fun s23 () Bool (= s5 s22))
; [15:11:43.498] Received: success
; [15:11:43.500] Sending:
(define-fun s24 () Bool (and s20 s23))
; [15:11:43.501] Received: success
; [15:11:43.503] Sending:
(define-fun s25 () Bool (= s3 s6))
; [15:11:43.505] Received: success
; [15:11:43.506] Sending:
(define-fun s26 () Bool (and s24 s25))
; [15:11:43.508] Received: success
; [15:11:43.510] Sending:
(define-fun s27 () Bool (<= s9 s4))
; [15:11:43.512] Received: success
; [15:11:43.513] Sending:
(define-fun s28 () Bool (and s26 s27))
; [15:11:43.515] Received: success
; [15:11:43.517] Sending:
(define-fun s29 () Bool (and s12 s28))
; [15:11:43.518] Received: success
; [15:11:43.520] Sending:
(define-fun s30 () Bool (<= s9 s3))
; [15:11:43.524] Received: success
; [15:11:43.525] Sending:
(define-fun s31 () Bool (and s29 s30))
; [15:11:43.527] Received: success
; [15:11:43.529] Sending:
(define-fun s32 () Int (+ s1 s3))
; [15:11:43.531] Received: success
; [15:11:43.533] Sending:
(define-fun s33 () Int (- s0))
; [15:11:43.534] Received: success
; [15:11:43.536] Sending:
(define-fun s34 () Bool (<= s15 s33))
; [15:11:43.538] Received: success
; [15:11:43.539] Sending:
(define-fun s35 () Int (+ s0 s17))
; [15:11:43.541] Received: success
; [15:11:43.543] Sending:
(define-fun s36 () Int (ite s34 s0 s35))
; [15:11:43.544] Received: success
; [15:11:43.546] Sending:
(define-fun s37 () Int (+ s32 s36))
; [15:11:43.548] Received: success
; [15:11:43.550] Sending:
(define-fun s38 () Bool (<= s9 s37))
; [15:11:43.552] Received: success
; [15:11:43.553] Sending:
(define-fun s39 () Bool (and s27 s38))
; [15:11:43.555] Received: success
; [15:11:43.556] Sending:
(define-fun s40 () Bool (and s11 s39))
; [15:11:43.558] Received: success
; [15:11:43.560] Sending:
(define-fun s41 () Bool (<= s9 s6))
; [15:11:43.562] Received: success
; [15:11:43.563] Sending:
(define-fun s42 () Bool (<= s6 s2))
; [15:11:43.565] Received: success
; [15:11:43.567] Sending:
(define-fun s43 () Bool (< s9 s5))
; [15:11:43.568] Received: success
; [15:11:43.570] Sending:
(define-fun s44 () Bool (<= s2 s37))
; [15:11:43.572] Received: success
; [15:11:43.573] Sending:
(define-fun s45 () Bool (distinct s5 s9))
; [15:11:43.575] Received: success
; [15:11:43.577] Sending:
(define-fun s46 () Bool (and s44 s45))
; [15:11:43.578] Received: success
; [15:11:43.580] Sending:
(define-fun s47 () Bool (and s43 s46))
; [15:11:43.581] Received: success
; [15:11:43.583] Sending:
(define-fun s48 () Bool (and s42 s47))
; [15:11:43.585] Received: success
; [15:11:43.586] Sending:
(define-fun s49 () Bool (and s41 s48))
; [15:11:43.588] Received: success
; [15:11:43.590] Sending:
(define-fun s50 () Bool (and s40 s49))
; [15:11:43.591] Received: success
; [15:11:43.593] Sending:
(define-fun s51 () Bool (<= s9 s7))
; [15:11:43.595] Received: success
; [15:11:43.596] Sending:
(define-fun s52 () Bool (= s5 s9))
; [15:11:43.598] Received: success
; [15:11:43.600] Sending:
(define-fun s53 () Int (- s6))
; [15:11:43.601] Received: success
; [15:11:43.603] Sending:
(define-fun s54 () Int (+ s2 s53))
; [15:11:43.605] Received: success
; [15:11:43.606] Sending:
(define-fun s55 () Int (+ s5 s54))
; [15:11:43.608] Received: success
; [15:11:43.610] Sending:
(define-fun s56 () Int (+ s15 s55))
; [15:11:43.611] Received: success
; [15:11:43.613] Sending:
(define-fun s57 () Int (mod s56 s5))
; [15:11:43.615] Received: success
; [15:11:43.616] Sending:
(define-fun s58 () Int (ite s52 s56 s57))
; [15:11:43.618] Received: success
; [15:11:43.620] Sending:
(define-fun s59 () Bool (>= s56 s9))
; [15:11:43.622] Received: success
; [15:11:43.623] Sending:
(define-fun s60 () Bool (= s9 s58))
; [15:11:43.625] Received: success
; [15:11:43.627] Sending:
(define-fun s61 () Bool (or s59 s60))
; [15:11:43.628] Received: success
; [15:11:43.630] Sending:
(define-fun s62 () Bool (> s5 s9))
; [15:11:43.632] Received: success
; [15:11:43.634] Sending:
(define-fun s63 () Int (ite s62 s21 s15))
; [15:11:43.636] Received: success
; [15:11:43.637] Sending:
(define-fun s64 () Int (ite s61 s9 s63))
; [15:11:43.639] Received: success
; [15:11:43.641] Sending:
(define-fun s65 () Int (* s5 s64))
; [15:11:43.643] Received: success
; [15:11:43.645] Sending:
(define-fun s66 () Int (- s58 s65))
; [15:11:43.646] Received: success
; [15:11:43.648] Sending:
(define-fun s67 () Int (ite s52 s56 s66))
; [15:11:43.650] Received: success
; [15:11:43.651] Sending:
(define-fun s68 () Bool (> s67 s9))
; [15:11:43.653] Received: success
; [15:11:43.655] Sending:
(define-fun s69 () Bool (< s67 s9))
; [15:11:43.657] Received: success
; [15:11:43.658] Sending:
(define-fun s70 () Int (ite s69 s15 s67))
; [15:11:43.660] Received: success
; [15:11:43.662] Sending:
(define-fun s71 () Int (ite s68 s21 s70))
; [15:11:43.664] Received: success
; [15:11:43.666] Sending:
(define-fun s72 () Bool (< s5 s9))
; [15:11:43.667] Received: success
; [15:11:43.669] Sending:
(define-fun s73 () Int (ite s72 s15 s5))
; [15:11:43.671] Received: success
; [15:11:43.673] Sending:
(define-fun s74 () Int (ite s62 s21 s73))
; [15:11:43.675] Received: success
; [15:11:43.676] Sending:
(define-fun s75 () Int (- s74))
; [15:11:43.678] Received: success
; [15:11:43.680] Sending:
(define-fun s76 () Bool (= s71 s75))
; [15:11:43.682] Received: success
; [15:11:43.684] Sending:
(define-fun s77 () Int (div s56 s5))
; [15:11:43.685] Received: success
; [15:11:43.687] Sending:
(define-fun s78 () Int (ite s52 s9 s77))
; [15:11:43.689] Received: success
; [15:11:43.691] Sending:
(define-fun s79 () Int (+ s64 s78))
; [15:11:43.693] Received: success
; [15:11:43.694] Sending:
(define-fun s80 () Int (ite s52 s9 s79))
; [15:11:43.696] Received: success
; [15:11:43.698] Sending:
(define-fun s81 () Int (- s80 s21))
; [15:11:43.699] Received: success
; [15:11:43.701] Sending:
(define-fun s82 () Int (ite s76 s81 s80))
; [15:11:43.703] Received: success
; [15:11:43.704] Sending:
(define-fun s83 () Int (ite s52 s9 s82))
; [15:11:43.706] Received: success
; [15:11:43.708] Sending:
(define-fun s84 () Bool (< s7 s83))
; [15:11:43.710] Received: success
; [15:11:43.711] Sending:
(define-fun s85 () Bool (and s51 s84))
; [15:11:43.713] Received: success
; [15:11:43.715] Sending:
(define-fun s86 () Int (* s5 s7))
; [15:11:43.716] Received: success
; [15:11:43.718] Sending:
(define-fun s87 () Int (+ s6 s86))
; [15:11:43.720] Received: success
; [15:11:43.722] Sending:
(define-fun s88 () Bool (<= s9 s87))
; [15:11:43.724] Received: success
; [15:11:43.725] Sending:
(define-fun s89 () Bool (< s87 s37))
; [15:11:43.727] Received: success
; [15:11:43.729] Sending:
(define-fun s90 () Bool (and s88 s89))
; [15:11:43.731] Received: success
; [15:11:43.733] Sending:
(define-fun s91 () Bool (distinct s4 s15))
; [15:11:43.734] Received: success
; [15:11:43.736] Sending:
(define-fun s92 () Bool (< s87 s3))
; [15:11:43.738] Received: success
; [15:11:43.740] Sending:
(define-fun s93 () Int (+ s3 s36))
; [15:11:43.741] Received: success
; [15:11:43.747] Sending:
(define-fun s94 () Bool (<= s93 s87))
; [15:11:43.749] Received: success
; [15:11:43.751] Sending:
(define-fun s95 () Bool (= s9 s22))
; [15:11:43.752] Received: success
; [15:11:43.754] Sending:
(define-fun s96 () Int (- s3))
; [15:11:43.756] Received: success
; [15:11:43.757] Sending:
(define-fun s97 () Int (+ s87 s96))
; [15:11:43.759] Received: success
; [15:11:43.761] Sending:
(define-fun s98 () Int (mod s97 s22))
; [15:11:43.762] Received: success
; [15:11:43.764] Sending:
(define-fun s99 () Int (ite s95 s97 s98))
; [15:11:43.766] Received: success
; [15:11:43.767] Sending:
(define-fun s100 () Bool (>= s97 s9))
; [15:11:43.769] Received: success
; [15:11:43.771] Sending:
(define-fun s101 () Bool (= s9 s99))
; [15:11:43.772] Received: success
; [15:11:43.774] Sending:
(define-fun s102 () Bool (or s100 s101))
; [15:11:43.776] Received: success
; [15:11:43.777] Sending:
(define-fun s103 () Bool (> s22 s9))
; [15:11:43.779] Received: success
; [15:11:43.781] Sending:
(define-fun s104 () Int (ite s103 s21 s15))
; [15:11:43.782] Received: success
; [15:11:43.784] Sending:
(define-fun s105 () Int (ite s102 s9 s104))
; [15:11:43.786] Received: success
; [15:11:43.787] Sending:
(define-fun s106 () Int (* s22 s105))
; [15:11:43.789] Received: success
; [15:11:43.790] Sending:
(define-fun s107 () Int (- s99 s106))
; [15:11:43.792] Received: success
; [15:11:43.794] Sending:
(define-fun s108 () Int (ite s95 s97 s107))
; [15:11:43.795] Received: success
; [15:11:43.797] Sending:
(define-fun s109 () Bool (> s108 s9))
; [15:11:43.799] Received: success
; [15:11:43.801] Sending:
(define-fun s110 () Bool (< s108 s9))
; [15:11:43.802] Received: success
; [15:11:43.804] Sending:
(define-fun s111 () Int (ite s110 s15 s108))
; [15:11:43.805] Received: success
; [15:11:43.807] Sending:
(define-fun s112 () Int (ite s109 s21 s111))
; [15:11:43.809] Received: success
; [15:11:43.810] Sending:
(define-fun s113 () Bool (< s22 s9))
; [15:11:43.812] Received: success
; [15:11:43.813] Sending:
(define-fun s114 () Int (ite s113 s15 s22))
; [15:11:43.815] Received: success
; [15:11:43.817] Sending:
(define-fun s115 () Int (ite s103 s21 s114))
; [15:11:43.819] Received: success
; [15:11:43.820] Sending:
(define-fun s116 () Int (- s115))
; [15:11:43.822] Received: success
; [15:11:43.824] Sending:
(define-fun s117 () Bool (= s112 s116))
; [15:11:43.825] Received: success
; [15:11:43.827] Sending:
(define-fun s118 () Int (+ s22 s108))
; [15:11:43.829] Received: success
; [15:11:43.830] Sending:
(define-fun s119 () Int (ite s117 s118 s108))
; [15:11:43.832] Received: success
; [15:11:43.834] Sending:
(define-fun s120 () Int (ite s95 s97 s119))
; [15:11:43.835] Received: success
; [15:11:43.837] Sending:
(define-fun s121 () Bool (distinct s9 s120))
; [15:11:43.839] Received: success
; [15:11:43.841] Sending:
(define-fun s122 () Bool (or s94 s121))
; [15:11:43.843] Received: success
; [15:11:43.844] Sending:
(define-fun s123 () Bool (or s92 s122))
; [15:11:43.846] Received: success
; [15:11:43.848] Sending:
(define-fun s124 () Int (div s97 s22))
; [15:11:43.849] Received: success
; [15:11:43.851] Sending:
(define-fun s125 () Int (ite s95 s9 s124))
; [15:11:43.853] Received: success
; [15:11:43.855] Sending:
(define-fun s126 () Int (+ s105 s125))
; [15:11:43.856] Received: success
; [15:11:43.858] Sending:
(define-fun s127 () Int (ite s95 s9 s126))
; [15:11:43.860] Received: success
; [15:11:43.861] Sending:
(define-fun s128 () Int (- s127 s21))
; [15:11:43.863] Received: success
; [15:11:43.865] Sending:
(define-fun s129 () Int (ite s117 s128 s127))
; [15:11:43.867] Received: success
; [15:11:43.868] Sending:
(define-fun s130 () Int (ite s95 s9 s129))
; [15:11:43.870] Received: success
; [15:11:43.872] Sending:
(define-fun s131 () Bool (<= s9 s130))
; [15:11:43.873] Received: success
; [15:11:43.875] Sending:
(define-fun s132 () Bool (< s130 s0))
; [15:11:43.877] Received: success
; [15:11:43.878] Sending:
(define-fun s133 () Bool (and s131 s132))
; [15:11:43.880] Received: success
; [15:11:43.882] Sending:
(define-fun s134 () Bool (or s123 s133))
; [15:11:43.884] Received: success
; [15:11:43.885] Sending:
(define-fun s135 () Bool (and s91 s134))
; [15:11:43.887] Received: success
; [15:11:43.888] Sending:
(define-fun s136 () Bool (and s90 s135))
; [15:11:43.890] Received: success
; [15:11:43.892] Sending:
(define-fun s137 () Bool (and s85 s136))
; [15:11:43.893] Received: success
; [15:11:43.895] Sending:
(define-fun s138 () Bool (< s7 s0))
; [15:11:43.897] Received: success
; [15:11:43.898] Sending:
(define-fun s139 () Bool (and s51 s138))
; [15:11:43.900] Received: success
; [15:11:43.902] Sending:
(define-fun s140 () Bool (= s0 s83))
; [15:11:43.903] Received: success
; [15:11:43.905] Sending:
(define-fun s141 () Bool (tfunc2_81 s130))
; [15:11:43.907] Received: success
; [15:11:43.908] Sending:
(define-fun s142 () Bool (ite s123 s8 s141))
; [15:11:43.910] Received: success
; [15:11:43.911] Sending:
(define-fun s143 () Bool (tfunc2_81 s7))
; [15:11:43.913] Received: success
; [15:11:43.915] Sending:
(define-fun s144 () Bool (= s142 s143))
; [15:11:43.917] Received: success
; [15:11:43.918] Sending:
(define-fun s145 () Bool (and s140 s144))
; [15:11:43.920] Received: success
; [15:11:43.921] Sending:
(define-fun s146 () Bool (and s139 s145))
; [15:11:43.923] Received: success
; [15:11:43.925] Sending:
(define-fun s147 () Bool (and s137 s146))
; [15:11:43.927] Received: success
; [15:11:43.928] Sending:
(define-fun s148 () Bool (and s11 s147))
; [15:11:43.930] Received: success
; [15:11:43.932] Sending:
(define-fun s149 () Bool (and s50 s148))
; [15:11:43.933] Received: success
; [15:11:43.935] Sending:
(define-fun s150 () Bool (and s31 s149))
; [15:11:43.936] Received: success
; [15:11:43.938] Sending:
(assert s150)
; [15:11:43.940] Received: success
; [15:11:43.941] Sending:
(check-sat)

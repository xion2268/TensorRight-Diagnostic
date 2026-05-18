;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 15:10:26.259935754 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /home/danda/tools/cvc5-poly-install/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [15:10:26.263] [Timeout: 5s] Sending:
(set-option :print-success true)
; [15:10:26.265] Received: success
; [15:10:26.267] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [15:10:26.268] Received: success
; [15:10:26.270] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [15:10:26.271] Received: success
; [15:10:26.273] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [15:10:26.275] Received: success
; [15:10:26.277] Sending:
(set-logic ALL) ; external query, using all logics.
; [15:10:26.278] Received: success
; [15:10:26.280] Sending:
(declare-fun s0 () Int)
; [15:10:26.282] Received: success
; [15:10:26.284] Sending:
(declare-fun s1 () Int)
; [15:10:26.285] Received: success
; [15:10:26.287] Sending:
(declare-fun s2 () Int)
; [15:10:26.288] Received: success
; [15:10:26.290] Sending:
(declare-fun s3 () Int)
; [15:10:26.292] Received: success
; [15:10:26.294] Sending:
(declare-fun s4 () Int)
; [15:10:26.295] Received: success
; [15:10:26.297] Sending:
(declare-fun s5 () Int)
; [15:10:26.299] Received: success
; [15:10:26.300] Sending:
(declare-fun s6 () Int)
; [15:10:26.302] Received: success
; [15:10:26.304] Sending:
(declare-fun s7 () Int)
; [15:10:26.305] Received: success
; [15:10:26.307] Sending:
(declare-fun s8 () Real)
; [15:10:26.309] Received: success
; [15:10:26.310] Sending:
(define-fun s9 () Int 0)
; [15:10:26.312] Received: success
; [15:10:26.314] Sending:
(declare-fun tfunc2_82 (Int) Real)
; [15:10:26.316] Received: success
; [15:10:26.318] Sending:
(define-fun s10 () Real (tfunc2_82 s9))
; [15:10:26.319] Received: success
; [15:10:26.321] Sending:
(define-fun s13 () Int (- 1))
; [15:10:26.323] Received: success
; [15:10:26.324] Sending:
(define-fun s19 () Int 1)
; [15:10:26.326] Received: success
; [15:10:26.327] Sending:
(define-fun s11 () Bool (<= s9 s0))
; [15:10:26.329] Received: success
; [15:10:26.330] Sending:
(define-fun s12 () Int (+ s2 s3))
; [15:10:26.332] Received: success
; [15:10:26.334] Sending:
(define-fun s14 () Int (+ s2 s13))
; [15:10:26.335] Received: success
; [15:10:26.337] Sending:
(define-fun s15 () Int (* s4 s14))
; [15:10:26.338] Received: success
; [15:10:26.340] Sending:
(define-fun s16 () Int (+ s12 s15))
; [15:10:26.342] Received: success
; [15:10:26.344] Sending:
(define-fun s17 () Bool (= s1 s16))
; [15:10:26.349] Received: success
; [15:10:26.351] Sending:
(define-fun s18 () Bool (and s11 s17))
; [15:10:26.353] Received: success
; [15:10:26.354] Sending:
(define-fun s20 () Int (+ s4 s19))
; [15:10:26.356] Received: success
; [15:10:26.358] Sending:
(define-fun s21 () Bool (= s5 s20))
; [15:10:26.359] Received: success
; [15:10:26.361] Sending:
(define-fun s22 () Bool (and s18 s21))
; [15:10:26.362] Received: success
; [15:10:26.364] Sending:
(define-fun s23 () Bool (= s3 s6))
; [15:10:26.366] Received: success
; [15:10:26.367] Sending:
(define-fun s24 () Bool (and s22 s23))
; [15:10:26.369] Received: success
; [15:10:26.371] Sending:
(define-fun s25 () Bool (<= s9 s4))
; [15:10:26.372] Received: success
; [15:10:26.374] Sending:
(define-fun s26 () Bool (and s24 s25))
; [15:10:26.376] Received: success
; [15:10:26.378] Sending:
(define-fun s27 () Bool (and s11 s26))
; [15:10:26.379] Received: success
; [15:10:26.381] Sending:
(define-fun s28 () Bool (<= s9 s3))
; [15:10:26.382] Received: success
; [15:10:26.384] Sending:
(define-fun s29 () Bool (and s27 s28))
; [15:10:26.386] Received: success
; [15:10:26.387] Sending:
(define-fun s30 () Bool (<= s9 s2))
; [15:10:26.389] Received: success
; [15:10:26.391] Sending:
(define-fun s31 () Bool (and s29 s30))
; [15:10:26.393] Received: success
; [15:10:26.394] Sending:
(define-fun s32 () Int (+ s0 s3))
; [15:10:26.396] Received: success
; [15:10:26.398] Sending:
(define-fun s33 () Int (- s2))
; [15:10:26.399] Received: success
; [15:10:26.401] Sending:
(define-fun s34 () Bool (<= s13 s33))
; [15:10:26.403] Received: success
; [15:10:26.405] Sending:
(define-fun s35 () Int (+ s2 s15))
; [15:10:26.406] Received: success
; [15:10:26.408] Sending:
(define-fun s36 () Int (ite s34 s2 s35))
; [15:10:26.410] Received: success
; [15:10:26.412] Sending:
(define-fun s37 () Int (+ s32 s36))
; [15:10:26.413] Received: success
; [15:10:26.415] Sending:
(define-fun s38 () Bool (<= s9 s37))
; [15:10:26.417] Received: success
; [15:10:26.418] Sending:
(define-fun s39 () Bool (and s25 s38))
; [15:10:26.420] Received: success
; [15:10:26.422] Sending:
(define-fun s40 () Bool (and s30 s39))
; [15:10:26.423] Received: success
; [15:10:26.425] Sending:
(define-fun s41 () Bool (<= s9 s6))
; [15:10:26.427] Received: success
; [15:10:26.428] Sending:
(define-fun s42 () Bool (<= s6 s1))
; [15:10:26.430] Received: success
; [15:10:26.432] Sending:
(define-fun s43 () Bool (< s9 s5))
; [15:10:26.433] Received: success
; [15:10:26.435] Sending:
(define-fun s44 () Bool (<= s1 s37))
; [15:10:26.437] Received: success
; [15:10:26.438] Sending:
(define-fun s45 () Bool (distinct s5 s9))
; [15:10:26.440] Received: success
; [15:10:26.442] Sending:
(define-fun s46 () Bool (and s44 s45))
; [15:10:26.443] Received: success
; [15:10:26.445] Sending:
(define-fun s47 () Bool (and s43 s46))
; [15:10:26.447] Received: success
; [15:10:26.448] Sending:
(define-fun s48 () Bool (and s42 s47))
; [15:10:26.450] Received: success
; [15:10:26.452] Sending:
(define-fun s49 () Bool (and s41 s48))
; [15:10:26.453] Received: success
; [15:10:26.455] Sending:
(define-fun s50 () Bool (and s40 s49))
; [15:10:26.456] Received: success
; [15:10:26.458] Sending:
(define-fun s51 () Bool (and s31 s50))
; [15:10:26.460] Received: success
; [15:10:26.462] Sending:
(define-fun s52 () Bool (<= s9 s7))
; [15:10:26.463] Received: success
; [15:10:26.465] Sending:
(define-fun s53 () Bool (= s5 s9))
; [15:10:26.467] Received: success
; [15:10:26.469] Sending:
(define-fun s54 () Int (- s6))
; [15:10:26.470] Received: success
; [15:10:26.472] Sending:
(define-fun s55 () Int (+ s1 s54))
; [15:10:26.474] Received: success
; [15:10:26.475] Sending:
(define-fun s56 () Int (+ s5 s55))
; [15:10:26.477] Received: success
; [15:10:26.479] Sending:
(define-fun s57 () Int (+ s13 s56))
; [15:10:26.481] Received: success
; [15:10:26.483] Sending:
(define-fun s58 () Int (mod s57 s5))
; [15:10:26.484] Received: success
; [15:10:26.486] Sending:
(define-fun s59 () Int (ite s53 s57 s58))
; [15:10:26.487] Received: success
; [15:10:26.489] Sending:
(define-fun s60 () Bool (>= s57 s9))
; [15:10:26.491] Received: success
; [15:10:26.492] Sending:
(define-fun s61 () Bool (= s9 s59))
; [15:10:26.494] Received: success
; [15:10:26.496] Sending:
(define-fun s62 () Bool (or s60 s61))
; [15:10:26.497] Received: success
; [15:10:26.499] Sending:
(define-fun s63 () Bool (> s5 s9))
; [15:10:26.501] Received: success
; [15:10:26.502] Sending:
(define-fun s64 () Int (ite s63 s19 s13))
; [15:10:26.504] Received: success
; [15:10:26.506] Sending:
(define-fun s65 () Int (ite s62 s9 s64))
; [15:10:26.507] Received: success
; [15:10:26.509] Sending:
(define-fun s66 () Int (* s5 s65))
; [15:10:26.511] Received: success
; [15:10:26.512] Sending:
(define-fun s67 () Int (- s59 s66))
; [15:10:26.514] Received: success
; [15:10:26.516] Sending:
(define-fun s68 () Int (ite s53 s57 s67))
; [15:10:26.517] Received: success
; [15:10:26.519] Sending:
(define-fun s69 () Bool (> s68 s9))
; [15:10:26.521] Received: success
; [15:10:26.522] Sending:
(define-fun s70 () Bool (< s68 s9))
; [15:10:26.524] Received: success
; [15:10:26.525] Sending:
(define-fun s71 () Int (ite s70 s13 s68))
; [15:10:26.527] Received: success
; [15:10:26.529] Sending:
(define-fun s72 () Int (ite s69 s19 s71))
; [15:10:26.530] Received: success
; [15:10:26.532] Sending:
(define-fun s73 () Bool (< s5 s9))
; [15:10:26.534] Received: success
; [15:10:26.536] Sending:
(define-fun s74 () Int (ite s73 s13 s5))
; [15:10:26.537] Received: success
; [15:10:26.539] Sending:
(define-fun s75 () Int (ite s63 s19 s74))
; [15:10:26.541] Received: success
; [15:10:26.543] Sending:
(define-fun s76 () Int (- s75))
; [15:10:26.544] Received: success
; [15:10:26.546] Sending:
(define-fun s77 () Bool (= s72 s76))
; [15:10:26.548] Received: success
; [15:10:26.549] Sending:
(define-fun s78 () Int (div s57 s5))
; [15:10:26.551] Received: success
; [15:10:26.553] Sending:
(define-fun s79 () Int (ite s53 s9 s78))
; [15:10:26.554] Received: success
; [15:10:26.556] Sending:
(define-fun s80 () Int (+ s65 s79))
; [15:10:26.558] Received: success
; [15:10:26.559] Sending:
(define-fun s81 () Int (ite s53 s9 s80))
; [15:10:26.563] Received: success
; [15:10:26.565] Sending:
(define-fun s82 () Int (- s81 s19))
; [15:10:26.567] Received: success
; [15:10:26.568] Sending:
(define-fun s83 () Int (ite s77 s82 s81))
; [15:10:26.570] Received: success
; [15:10:26.571] Sending:
(define-fun s84 () Int (ite s53 s9 s83))
; [15:10:26.573] Received: success
; [15:10:26.575] Sending:
(define-fun s85 () Bool (< s7 s84))
; [15:10:26.576] Received: success
; [15:10:26.578] Sending:
(define-fun s86 () Bool (and s52 s85))
; [15:10:26.580] Received: success
; [15:10:26.582] Sending:
(define-fun s87 () Int (* s5 s7))
; [15:10:26.583] Received: success
; [15:10:26.585] Sending:
(define-fun s88 () Int (+ s6 s87))
; [15:10:26.586] Received: success
; [15:10:26.588] Sending:
(define-fun s89 () Bool (<= s9 s88))
; [15:10:26.590] Received: success
; [15:10:26.591] Sending:
(define-fun s90 () Bool (< s88 s37))
; [15:10:26.593] Received: success
; [15:10:26.595] Sending:
(define-fun s91 () Bool (and s89 s90))
; [15:10:26.597] Received: success
; [15:10:26.598] Sending:
(define-fun s92 () Bool (distinct s4 s13))
; [15:10:26.600] Received: success
; [15:10:26.601] Sending:
(define-fun s93 () Bool (< s88 s3))
; [15:10:26.603] Received: success
; [15:10:26.605] Sending:
(define-fun s94 () Int (+ s3 s36))
; [15:10:26.606] Received: success
; [15:10:26.608] Sending:
(define-fun s95 () Bool (<= s94 s88))
; [15:10:26.610] Received: success
; [15:10:26.612] Sending:
(define-fun s96 () Bool (= s9 s20))
; [15:10:26.614] Received: success
; [15:10:26.615] Sending:
(define-fun s97 () Int (- s3))
; [15:10:26.617] Received: success
; [15:10:26.618] Sending:
(define-fun s98 () Int (+ s88 s97))
; [15:10:26.620] Received: success
; [15:10:26.622] Sending:
(define-fun s99 () Int (mod s98 s20))
; [15:10:26.623] Received: success
; [15:10:26.625] Sending:
(define-fun s100 () Int (ite s96 s98 s99))
; [15:10:26.626] Received: success
; [15:10:26.628] Sending:
(define-fun s101 () Bool (>= s98 s9))
; [15:10:26.630] Received: success
; [15:10:26.631] Sending:
(define-fun s102 () Bool (= s9 s100))
; [15:10:26.633] Received: success
; [15:10:26.634] Sending:
(define-fun s103 () Bool (or s101 s102))
; [15:10:26.636] Received: success
; [15:10:26.638] Sending:
(define-fun s104 () Bool (> s20 s9))
; [15:10:26.640] Received: success
; [15:10:26.641] Sending:
(define-fun s105 () Int (ite s104 s19 s13))
; [15:10:26.643] Received: success
; [15:10:26.645] Sending:
(define-fun s106 () Int (ite s103 s9 s105))
; [15:10:26.646] Received: success
; [15:10:26.648] Sending:
(define-fun s107 () Int (* s20 s106))
; [15:10:26.650] Received: success
; [15:10:26.652] Sending:
(define-fun s108 () Int (- s100 s107))
; [15:10:26.654] Received: success
; [15:10:26.655] Sending:
(define-fun s109 () Int (ite s96 s98 s108))
; [15:10:26.657] Received: success
; [15:10:26.659] Sending:
(define-fun s110 () Bool (> s109 s9))
; [15:10:26.661] Received: success
; [15:10:26.662] Sending:
(define-fun s111 () Bool (< s109 s9))
; [15:10:26.664] Received: success
; [15:10:26.665] Sending:
(define-fun s112 () Int (ite s111 s13 s109))
; [15:10:26.667] Received: success
; [15:10:26.669] Sending:
(define-fun s113 () Int (ite s110 s19 s112))
; [15:10:26.671] Received: success
; [15:10:26.672] Sending:
(define-fun s114 () Bool (< s20 s9))
; [15:10:26.674] Received: success
; [15:10:26.676] Sending:
(define-fun s115 () Int (ite s114 s13 s20))
; [15:10:26.678] Received: success
; [15:10:26.679] Sending:
(define-fun s116 () Int (ite s104 s19 s115))
; [15:10:26.681] Received: success
; [15:10:26.683] Sending:
(define-fun s117 () Int (- s116))
; [15:10:26.685] Received: success
; [15:10:26.686] Sending:
(define-fun s118 () Bool (= s113 s117))
; [15:10:26.688] Received: success
; [15:10:26.691] Sending:
(define-fun s119 () Int (+ s20 s109))
; [15:10:26.693] Received: success
; [15:10:26.695] Sending:
(define-fun s120 () Int (ite s118 s119 s109))
; [15:10:26.696] Received: success
; [15:10:26.698] Sending:
(define-fun s121 () Int (ite s96 s98 s120))
; [15:10:26.700] Received: success
; [15:10:26.701] Sending:
(define-fun s122 () Bool (distinct s9 s121))
; [15:10:26.703] Received: success
; [15:10:26.705] Sending:
(define-fun s123 () Bool (or s95 s122))
; [15:10:26.706] Received: success
; [15:10:26.708] Sending:
(define-fun s124 () Bool (or s93 s123))
; [15:10:26.710] Received: success
; [15:10:26.711] Sending:
(define-fun s125 () Int (div s98 s20))
; [15:10:26.713] Received: success
; [15:10:26.714] Sending:
(define-fun s126 () Int (ite s96 s9 s125))
; [15:10:26.716] Received: success
; [15:10:26.718] Sending:
(define-fun s127 () Int (+ s106 s126))
; [15:10:26.719] Received: success
; [15:10:26.721] Sending:
(define-fun s128 () Int (ite s96 s9 s127))
; [15:10:26.723] Received: success
; [15:10:26.724] Sending:
(define-fun s129 () Int (- s128 s19))
; [15:10:26.726] Received: success
; [15:10:26.728] Sending:
(define-fun s130 () Int (ite s118 s129 s128))
; [15:10:26.730] Received: success
; [15:10:26.731] Sending:
(define-fun s131 () Int (ite s96 s9 s130))
; [15:10:26.733] Received: success
; [15:10:26.735] Sending:
(define-fun s132 () Bool (<= s9 s131))
; [15:10:26.736] Received: success
; [15:10:26.738] Sending:
(define-fun s133 () Bool (< s131 s2))
; [15:10:26.740] Received: success
; [15:10:26.741] Sending:
(define-fun s134 () Bool (and s132 s133))
; [15:10:26.743] Received: success
; [15:10:26.745] Sending:
(define-fun s135 () Bool (or s124 s134))
; [15:10:26.747] Received: success
; [15:10:26.748] Sending:
(define-fun s136 () Bool (and s92 s135))
; [15:10:26.750] Received: success
; [15:10:26.752] Sending:
(define-fun s137 () Bool (and s91 s136))
; [15:10:26.754] Received: success
; [15:10:26.755] Sending:
(define-fun s138 () Bool (and s86 s137))
; [15:10:26.757] Received: success
; [15:10:26.758] Sending:
(define-fun s139 () Bool (< s7 s2))
; [15:10:26.760] Received: success
; [15:10:26.761] Sending:
(define-fun s140 () Bool (and s52 s139))
; [15:10:26.763] Received: success
; [15:10:26.765] Sending:
(define-fun s141 () Bool (= s2 s84))
; [15:10:26.766] Received: success
; [15:10:26.768] Sending:
(define-fun s142 () Real (tfunc2_82 s131))
; [15:10:26.770] Received: success
; [15:10:26.772] Sending:
(define-fun s143 () Real (ite s124 s8 s142))
; [15:10:26.773] Received: success
; [15:10:26.779] Sending:
(define-fun s144 () Real (tfunc2_82 s7))
; [15:10:26.781] Received: success
; [15:10:26.783] Sending:
(define-fun s145 () Bool (= s143 s144))
; [15:10:26.784] Received: success
; [15:10:26.786] Sending:
(define-fun s146 () Bool (and s141 s145))
; [15:10:26.788] Received: success
; [15:10:26.789] Sending:
(define-fun s147 () Bool (and s140 s146))
; [15:10:26.791] Received: success
; [15:10:26.793] Sending:
(define-fun s148 () Bool (and s30 s147))
; [15:10:26.794] Received: success
; [15:10:26.796] Sending:
(define-fun s149 () Bool (not s148))
; [15:10:26.797] Received: success
; [15:10:26.799] Sending:
(define-fun s150 () Bool (and s138 s149))
; [15:10:26.801] Received: success
; [15:10:26.803] Sending:
(define-fun s151 () Bool (and s51 s150))
; [15:10:26.804] Received: success
; [15:10:26.806] Sending:
(assert s151)
; [15:10:26.808] Received: success
; [15:10:26.809] Sending:
(check-sat)
; [15:10:26.867] Received: unsat

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Finished at 2026-05-16 15:10:26.872492944 CDT
;;;
;;; Exit code: ExitSuccess
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

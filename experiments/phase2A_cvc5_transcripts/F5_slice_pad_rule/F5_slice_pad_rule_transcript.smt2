;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 13:06:45.962464519 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /usr/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [13:06:45.965] [Timeout: 5s] Sending:
(set-option :print-success true)
; [13:06:45.967] Received: success
; [13:06:45.969] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [13:06:45.971] Received: success
; [13:06:45.974] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [13:06:45.976] Received: success
; [13:06:45.978] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [13:06:45.980] Received: success
; [13:06:45.982] Sending:
(set-logic ALL) ; external query, using all logics.
; [13:06:45.984] Received: success
; [13:06:45.986] Sending:
(declare-fun s0 () Int)
; [13:06:45.988] Received: success
; [13:06:45.990] Sending:
(declare-fun s1 () Int)
; [13:06:45.992] Received: success
; [13:06:45.994] Sending:
(declare-fun s2 () Int)
; [13:06:45.996] Received: success
; [13:06:45.998] Sending:
(declare-fun s3 () Int)
; [13:06:46.000] Received: success
; [13:06:46.002] Sending:
(declare-fun s4 () Int)
; [13:06:46.004] Received: success
; [13:06:46.006] Sending:
(declare-fun s5 () Int)
; [13:06:46.008] Received: success
; [13:06:46.010] Sending:
(declare-fun s6 () Int)
; [13:06:46.012] Received: success
; [13:06:46.014] Sending:
(declare-fun s7 () Int)
; [13:06:46.016] Received: success
; [13:06:46.020] Sending:
(define-fun s8 () Int 0)
; [13:06:46.022] Received: (error "Error in option parsing: Cannot use --nl-cov without configuring with --poly.")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Caught an exception at 2026-05-16 13:06:46.025042211 CDT
;;;
;;;   fd:76: hFlush: resource vanished (Broken pipe)
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Finished at 2026-05-16 13:06:46.026926532 CDT
;;;
;;; Exit code: ExitFailure 1
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

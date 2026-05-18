;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;; SBV: Starting at 2026-05-16 13:05:37.211871069 CDT
;;;
;;;           Solver    : CVC5
;;;           Executable: /usr/bin/cvc5
;;;           Options   : --lang smt --incremental --nl-cov
;;;
;;; This file is an auto-generated loadable SMT-Lib file.
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

; [13:05:37.218] [Timeout: 5s] Sending:
(set-option :print-success true)
; [13:05:37.241] Received: success
; [13:05:37.243] [Timeout: 1s] Sending:
(set-option :global-declarations true)
; [13:05:37.245] Received: success
; [13:05:37.247] [Timeout: 1s] Sending:
(set-option :diagnostic-output-channel "stdout")
; [13:05:37.248] Received: success
; [13:05:37.250] [Timeout: 1s] Sending:
(set-option :produce-models true)
; [13:05:37.252] Received: success
; [13:05:37.253] Sending:
(set-logic ALL) ; external query, using all logics.
; [13:05:37.257] Received: success
; [13:05:37.259] Sending:
(assert false)
; [13:05:37.264] Received: (error "Error in option parsing: Cannot use --nl-cov without configuring with --poly.")

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Caught an exception at 2026-05-16 13:05:37.266485759 CDT
;;;
;;;   fd:76: hFlush: resource vanished (Broken pipe)
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;; SBV: Finished at 2026-05-16 13:05:37.268117654 CDT
;;;
;;; Exit code: ExitFailure 1
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

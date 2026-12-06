-- Grounded in shors-algorithm-order-finding (main.py, scripts/audit-crypto.mjs, scripts/generate-urs-certificate.ts, scripts/reality-universal.ts)
namespace LeanVerify
def shors_algorithm_order_findingQuotaCap : Nat := 10000
def shors_algorithm_order_findingEpochUnit : Nat := 100000
inductive ShorsAlgorithmOrderFindingStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify

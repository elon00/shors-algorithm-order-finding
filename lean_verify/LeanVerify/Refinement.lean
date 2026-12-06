import LeanVerify.Correctness
namespace LeanVerify
def shors_algorithm_order_findingInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (shors_algorithm_order_findingExecute shors_algorithm_order_findingInitNode 101 5 true).isSome = true := by decide
example : shors_algorithm_order_findingExecute shors_algorithm_order_findingInitNode 101 5 false = none := by decide
example : shors_algorithm_order_findingExecute { shors_algorithm_order_findingInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify

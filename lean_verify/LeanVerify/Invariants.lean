import LeanVerify.Transitions
namespace LeanVerify
def shors_algorithm_order_findingWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= shors_algorithm_order_findingQuotaCap
end LeanVerify

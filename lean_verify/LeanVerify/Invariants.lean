import LeanVerify.Transitions
namespace LeanVerify
def barbados_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= barbados_sovereign_aiQuotaCap
end LeanVerify

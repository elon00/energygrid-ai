import LeanVerify.Transitions
namespace LeanVerify
def energygrid_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= energygrid_aiQuotaCap
end LeanVerify

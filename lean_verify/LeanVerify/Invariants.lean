import LeanVerify.Transitions
namespace LeanVerify
def curaxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= curaxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

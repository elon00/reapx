import LeanVerify.Transitions
namespace LeanVerify
def reapxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= reapxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

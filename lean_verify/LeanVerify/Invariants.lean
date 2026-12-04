import LeanVerify.Transitions
namespace LeanVerify
def proofxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= proofxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

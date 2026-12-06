import LeanVerify.Transitions
namespace LeanVerify
def super_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= super_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

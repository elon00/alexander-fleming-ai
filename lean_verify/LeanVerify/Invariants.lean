import LeanVerify.Transitions
namespace LeanVerify
def alexander_fleming_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= alexander_fleming_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

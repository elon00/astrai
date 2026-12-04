import LeanVerify.Transitions
namespace LeanVerify
def astraiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= astraiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

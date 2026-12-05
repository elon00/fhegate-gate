import LeanVerify.Transitions
namespace LeanVerify
def fhegate_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fhegate_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

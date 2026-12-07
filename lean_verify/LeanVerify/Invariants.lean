import LeanVerify.Transitions
namespace LeanVerify
def kitsune_nine_tail_morpherSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= kitsune_nine_tail_morpherMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

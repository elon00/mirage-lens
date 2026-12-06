import LeanVerify.Transitions
namespace LeanVerify
def mirage_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= mirage_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

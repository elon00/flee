import LeanVerify.Transitions
namespace LeanVerify
def fleeSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fleeMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

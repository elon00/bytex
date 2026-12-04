import LeanVerify.Transitions
namespace LeanVerify
def bytexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bytexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

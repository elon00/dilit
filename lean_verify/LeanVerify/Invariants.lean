import LeanVerify.Transitions
namespace LeanVerify
def dilitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dilitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

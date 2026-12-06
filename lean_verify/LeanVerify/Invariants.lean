import LeanVerify.Transitions
namespace LeanVerify
def rtgsclear_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rtgsclear_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify

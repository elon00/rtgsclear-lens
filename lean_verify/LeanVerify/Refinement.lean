import LeanVerify.Correctness
namespace LeanVerify
def rtgsclear_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rtgsclear_lensMint rtgsclear_lensInit 2 (2 * rtgsclear_lensUnitCostWei)).isSome = true := by decide
example : rtgsclear_lensMint { rtgsclear_lensInit with locked := 2 } 1 rtgsclear_lensUnitCostWei = none := by decide
example : rtgsclear_lensAcceptOwner rtgsclear_lensInit 0 = none := by decide
end LeanVerify

-- Grounded in rtgsclear-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rtgsclear_lensUnitCostWei : Nat := 100000
def rtgsclear_lensMaxCap : Nat := 10000
def rtgsclear_lensDecimals : Nat := 18
inductive RtgsclearLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

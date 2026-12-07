-- Grounded in kitsune-nine-tail-morpher (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kitsune_nine_tail_morpherUnitCostWei : Nat := 100000
def kitsune_nine_tail_morpherMaxCap : Nat := 10000
def kitsune_nine_tail_morpherDecimals : Nat := 18
inductive KitsuneNineTailMorpherErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

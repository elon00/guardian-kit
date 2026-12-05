-- Grounded in guardian-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def guardian_kitUnitCostWei : Nat := 100000
def guardian_kitMaxCap : Nat := 10000
def guardian_kitDecimals : Nat := 18
inductive GuardianKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

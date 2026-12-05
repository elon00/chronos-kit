-- Grounded in chronos-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def chronos_kitUnitCostWei : Nat := 100000
def chronos_kitMaxCap : Nat := 10000
def chronos_kitDecimals : Nat := 18
inductive ChronosKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify

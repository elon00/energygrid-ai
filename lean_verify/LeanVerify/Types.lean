-- Grounded in energygrid-ai (src/lib.rs, scripts/rea_inspector.py, scripts/rsi_engine.py, services/__init__.py)
namespace LeanVerify
def energygrid_aiQuotaCap : Nat := 10000
def energygrid_aiEpochUnit : Nat := 100000
inductive EnergygridAiStatus where
  | verified | missingSignature | replayRejected | quotaExceeded
  deriving Repr, DecidableEq
end LeanVerify

import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20230104405
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 17, stk. 1", "A20260079429", "10", 3⟩, ⟨"§ 47, stk. 3", "A20260079429", "67", 0⟩, ⟨"§ 48, stk. 1", "A20260079429", "64", 0⟩, ⟨"§ 48, stk. 1", "A20260079429", "45", 3⟩, ⟨"§ 48, stk. 2", "A20260079429", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "17", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20230104405

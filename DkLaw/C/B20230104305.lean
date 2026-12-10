import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20260079429

namespace DkLaw.C.B20230104305
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20250129429", "78", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 18", "A20260079429", "67", 0⟩, ⟨"§ 19, stk. 2", "A20260079429", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "50 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20230104305

import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20150084705
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 3", "A20260079429", "3", 1⟩, ⟨"§ 12, stk. 4", "A20260079429", "58", 0⟩, ⟨"§ 14, stk. 2", "A20260079429", "71", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "72", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "61", 3⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20150084705

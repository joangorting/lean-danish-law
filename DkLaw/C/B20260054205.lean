import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20260054205
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "55", 3⟩, ⟨"Indledning (hjemmel)", "A20260079429", "55", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "58", 4⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20260054205

import DkLaw.Basic
import DkLaw.D.A20260079429

namespace DkLaw.C.B20150119905
open DkLaw

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1", "A20260079429", "3", 1⟩, ⟨"§ 8, stk. 2", "A20260079429", "60", 0⟩, ⟨"Indledning (hjemmel)", "A20260079429", "59", 2⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20150119905

import DkLaw.Basic
import DkLaw.D.A20260098429

namespace DkLaw.C.B20140103705
open DkLaw

def extRefs_A20260098429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098429", "35", 1⟩, ⟨"§ 1, stk. 1", "A20260098429", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260098429", "35", 4⟩]
def expectedExtFaults_A20260098429_0 : List ParaFault := []
theorem ext_verified_A20260098429_0 : checkExtParaRefsTo DkLaw.D.A20260098429.law extRefs_A20260098429_0 = expectedExtFaults_A20260098429_0 := by decide +kernel

end DkLaw.C.B20140103705

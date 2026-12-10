import DkLaw.Basic
import DkLaw.D.A20260096429

namespace DkLaw.C.B20260104005
open DkLaw

def extRefs_A20260096429_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20260096429", "50 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260096429", "50", 3⟩, ⟨"Indledning (hjemmel)", "A20260096429", "50", 4⟩, ⟨"Indledning (hjemmel)", "A20260096429", "88", 3⟩]
def expectedExtFaults_A20260096429_0 : List ParaFault := []
theorem ext_verified_A20260096429_0 : checkExtParaRefsTo DkLaw.D.A20260096429.law extRefs_A20260096429_0 = expectedExtFaults_A20260096429_0 := by decide +kernel

end DkLaw.C.B20260104005

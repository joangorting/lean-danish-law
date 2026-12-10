import DkLaw.Basic
import DkLaw.D.A20260028529

namespace DkLaw.C.B20100121305
open DkLaw

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260028529", "42 f", 1⟩, ⟨"§ 3, stk. 2", "A20260028529", "14", 4⟩, ⟨"§ 13, stk. 2", "A20260028529", "42 h", 0⟩, ⟨"§ 21, stk. 2", "A20260028529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20260028529", "42 f", 4⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 f", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20100121305

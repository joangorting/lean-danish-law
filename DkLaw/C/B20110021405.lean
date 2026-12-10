import DkLaw.Basic
import DkLaw.D.A20260028529

namespace DkLaw.C.B20110021405
open DkLaw

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260028529", "42 l", 1⟩, ⟨"§ 3, stk. 2", "A20260028529", "14", 4⟩, ⟨"§ 13, stk. 2", "A20260028529", "42 n", 0⟩, ⟨"§ 19, stk. 2", "A20260028529", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20260028529", "42 k", 3⟩, ⟨"Indledning (hjemmel)", "A20260028529", "42 l", 4⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20260028529", "50 f", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20110021405

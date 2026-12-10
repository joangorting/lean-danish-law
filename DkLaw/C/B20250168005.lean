import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20250168005
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2", "A20260080829", "74 e", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "47", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "48", 7⟩, ⟨"§ 7, stk. 2", "A20260080829", "48 a", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "49", 5⟩, ⟨"§ 7, stk. 2", "A20260080829", "49", 6⟩, ⟨"§ 7, stk. 2", "A20260080829", "52 a", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "52 e", 0⟩, ⟨"§ 7, stk. 2", "A20260080829", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "57", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20250168005

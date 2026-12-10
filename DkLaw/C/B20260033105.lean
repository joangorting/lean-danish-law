import DkLaw.Basic
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260033105
open DkLaw

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080829", "79", 0⟩, ⟨"§ 2, stk. 2", "A20260080829", "86", 0⟩, ⟨"§ 2, stk. 2", "A20260080829", "87 a", 0⟩, ⟨"§ 2, stk. 2", "A20260080829", "87 b", 0⟩, ⟨"§ 5", "A20260080829", "87", 1⟩, ⟨"§ 6", "A20260080829", "65 a", 5⟩, ⟨"§ 7, stk. 3", "A20260080829", "86", 1⟩, ⟨"§ 9", "A20260080829", "87 a", 0⟩, ⟨"§ 9", "A20260080829", "87 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260080829", "65 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260080829", "79", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "85 e", 5⟩, ⟨"Indledning (hjemmel)", "A20260080829", "86", 6⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260033105

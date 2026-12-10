import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260110805
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 1, stk. 1", "A20210128429", "4", 0⟩, ⟨"§ 1, stk. 1", "A20210128429", "4 a", 0⟩, ⟨"§ 1, stk. 1", "A20210128429", "4 b", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20250129829", "327", 0⟩, ⟨"§ 1, stk. 3", "A20250129829", "328", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "325", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "326", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "330", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260110805

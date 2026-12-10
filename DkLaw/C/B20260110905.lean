import DkLaw.Basic
import DkLaw.D.A20210128429
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260110905
open DkLaw

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20210128429", "3", 0⟩, ⟨"§ 2, stk. 1", "A20210128429", "4", 0⟩, ⟨"§ 2, stk. 1", "A20210128429", "4 a", 0⟩, ⟨"§ 2, stk. 1", "A20210128429", "4 b", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "323", 1⟩, ⟨"§ 1, stk. 2", "A20250129829", "333", 5⟩, ⟨"Indledning (hjemmel)", "A20250129829", "323", 7⟩, ⟨"Indledning (hjemmel)", "A20250129829", "325", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "326", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260110905

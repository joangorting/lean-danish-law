import DkLaw.Basic
import DkLaw.D.A20260046529
import DkLaw.D.B20250139305

namespace DkLaw.C.B20220095105
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046529", "20", 1⟩, ⟨"§ 1, stk. 2", "A20260046529", "20", 18⟩, ⟨"§ 2", "A20260046529", "20", 1⟩, ⟨"§ 3, stk. 5", "A20260046529", "21", 7⟩, ⟨"§ 9, stk. 2", "A20260046529", "21", 1⟩, ⟨"§ 9, stk. 2", "A20260046529", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "22", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "22", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_B20250139305_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20250139305", "40", 0⟩]
def expectedExtFaults_B20250139305_0 : List ParaFault := []
theorem ext_verified_B20250139305_0 : checkExtParaRefsTo DkLaw.D.B20250139305.law extRefs_B20250139305_0 = expectedExtFaults_B20250139305_0 := by decide +kernel

end DkLaw.C.B20220095105

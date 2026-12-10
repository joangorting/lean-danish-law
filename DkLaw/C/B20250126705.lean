import DkLaw.Basic
import DkLaw.D.A20260095329
import DkLaw.D.B20250135405

namespace DkLaw.C.B20250126705
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "9 a", 2⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 a", 18⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 a", 21⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 3⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 2⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 4⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 5⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 j", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 k", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 m", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 n", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 g", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20250135405_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250135405", "25", 4⟩]
def expectedExtFaults_B20250135405_0 : List ParaFault := []
theorem ext_verified_B20250135405_0 : checkExtParaRefsTo DkLaw.D.B20250135405.law extRefs_B20250135405_0 = expectedExtFaults_B20250135405_0 := by decide +kernel

end DkLaw.C.B20250126705

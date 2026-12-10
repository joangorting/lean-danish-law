import DkLaw.Basic
import DkLaw.D.A20260095329
import DkLaw.D.B20250135405

namespace DkLaw.C.B20190025005
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 d", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 e", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9", 2⟩, ⟨"§ 2, stk. 1", "A20260095329", "11", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 f", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 i", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 n", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 p", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "17", 3⟩, ⟨"§ 2, stk. 1", "A20260095329", "9", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 b", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 q", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "40 e", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "4 d", 0⟩, ⟨"§ 5, stk. 1", "A20260095329", "9", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 g", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20250135405_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "B20250135405", "14", 2⟩, ⟨"§ 2, stk. 1", "B20250135405", "7", 0⟩, ⟨"§ 2, stk. 1", "B20250135405", "8", 0⟩]
def expectedExtFaults_B20250135405_0 : List ParaFault := []
theorem ext_verified_B20250135405_0 : checkExtParaRefsTo DkLaw.D.B20250135405.law extRefs_B20250135405_0 = expectedExtFaults_B20250135405_0 := by decide +kernel

end DkLaw.C.B20190025005

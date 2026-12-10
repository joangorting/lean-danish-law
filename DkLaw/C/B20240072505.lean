import DkLaw.Basic
import DkLaw.D.A20260044229
import DkLaw.D.B20240072305

namespace DkLaw.C.B20240072505
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20260044229", "49 e", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 i", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "49 p", 1⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

def extRefs_B20240072305_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "B20240072305", "24", 0⟩, ⟨"§ 8", "B20240072305", "26", 1⟩]
def expectedExtFaults_B20240072305_0 : List ParaFault := []
theorem ext_verified_B20240072305_0 : checkExtParaRefsTo DkLaw.D.B20240072305.law extRefs_B20240072305_0 = expectedExtFaults_B20240072305_0 := by decide +kernel

end DkLaw.C.B20240072505

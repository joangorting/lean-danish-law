import DkLaw.Basic
import DkLaw.D.A20260025729
import DkLaw.D.B20250170305

namespace DkLaw.C.B20250170205
open DkLaw

def extRefs_A20260025729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260025729", "3", 0⟩, ⟨"§ 4, stk. 2", "A20260025729", "3", 0⟩, ⟨"§ 4, stk. 3", "A20260025729", "3", 0⟩, ⟨"§ 26", "A20260025729", "3", 0⟩, ⟨"§ 27", "A20260025729", "3", 0⟩, ⟨"§ 28", "A20260025729", "3", 0⟩, ⟨"§ 30, stk. 1", "A20260025729", "3", 0⟩, ⟨"§ 31, stk. 1", "A20260025729", "3", 0⟩, ⟨"§ 114, stk. 1", "A20260025729", "12", 0⟩]
def expectedExtFaults_A20260025729_0 : List ParaFault := []
theorem ext_verified_A20260025729_0 : checkExtParaRefsTo DkLaw.D.A20260025729.law extRefs_A20260025729_0 = expectedExtFaults_A20260025729_0 := by decide +kernel

def extRefs_B20250170305_0 : List ExtParaRef := [⟨"§ 8", "B20250170305", "8", 0⟩]
def expectedExtFaults_B20250170305_0 : List ParaFault := []
theorem ext_verified_B20250170305_0 : checkExtParaRefsTo DkLaw.D.B20250170305.law extRefs_B20250170305_0 = expectedExtFaults_B20250170305_0 := by decide +kernel

end DkLaw.C.B20250170205

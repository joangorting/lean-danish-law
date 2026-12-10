import DkLaw.Basic
import DkLaw.D.A20250032129
import DkLaw.D.A20260040229

namespace DkLaw.C.B20140145205
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250032129", "43", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := []
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260040229", "69", 4⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20140145205

import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260028529

namespace DkLaw.C.B20020050705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "A20250129829", "564", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 2", "A20260028529", "50 a", 0⟩, ⟨"§ 10", "A20260028529", "50 c", 3⟩, ⟨"§ 10", "A20260028529", "50 c", 8⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20020050705

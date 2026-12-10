import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.A20260028529

namespace DkLaw.C.B19780065205
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "576", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 2", "A20260028529", "3", 2⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B19780065205

import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A19550014330
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5", "A20250129429", "109", 0⟩, ⟨"§ 5", "A20250129429", "110", 0⟩, ⟨"§ 5", "A20250129429", "110 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4", "A20250129829", "168", 0⟩, ⟨"§ 4", "A20250129829", "171", 0⟩, ⟨"§ 4", "A20250129829", "173", 0⟩, ⟨"§ 4", "A20250129829", "189", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19550014330

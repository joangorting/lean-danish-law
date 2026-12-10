import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A20090046730
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 5", "A20250129429", "152", 0⟩, ⟨"§ 5", "A20250129429", "152 c", 0⟩, ⟨"§ 5", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5", "A20250129829", "170", 1⟩, ⟨"§ 5", "A20250129829", "170", 2⟩, ⟨"§ 5", "A20250129829", "170", 4⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20090046730

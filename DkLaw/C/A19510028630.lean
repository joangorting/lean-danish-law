import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829

namespace DkLaw.C.A19510028630
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 31", "A20250129429", "79", 0⟩, ⟨"§ 31", "A20250129429", "78", 3⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 32", "A20250129829", "145 a", 0⟩, ⟨"§ 32", "A20250129829", "145 b", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 32", "A20250129829 § 145 b", "missing_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19510028630

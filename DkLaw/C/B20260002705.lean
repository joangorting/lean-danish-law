import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20260002705
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240028029", "96", 0⟩, ⟨"§ 13, stk. 1", "A20240028029", "96", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "47", 0⟩, ⟨"§ 1, stk. 1", "A20260080829", "70", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "46", 0⟩, ⟨"§ 7, stk. 1", "A20260080829", "75 i", 0⟩, ⟨"§ 7, stk. 1", "A20260080829", "75 n", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 7, stk. 1", "A20260080829 § 75 i", "missing_para"⟩, ⟨"§ 7, stk. 1", "A20260080829 § 75 n", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20260002705

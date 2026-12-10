import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260068029
import DkLaw.D.A20260080829

namespace DkLaw.C.A20150109029
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20240028029", "5", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 11, stk. 1", "A20240028029 § 5, stk. 2", "stk_out_of_range"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260080829", "55", 1⟩, ⟨"§ 1, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 1, stk. 2", "A20260080829", "55", 1⟩, ⟨"§ 1, stk. 3", "A20260080829", "74 a", 0⟩, ⟨"§ 2, stk. 1", "A20260080829", "55", 1⟩, ⟨"§ 2, stk. 1", "A20260080829", "52 k", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "53", 0⟩, ⟨"§ 11, stk. 1", "A20260080829", "74", 0⟩, ⟨"§ 12, stk. 2", "A20260080829", "98", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 2, stk. 1", "A20260080829 § 52 k", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.A20150109029

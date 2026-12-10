import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260068029
import DkLaw.D.A20260080829

namespace DkLaw.C.A20200010829
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 14", "A20240028029", "161", 2⟩, ⟨"§ 15 f, stk. 1", "A20240028029", "15", 0⟩, ⟨"§ 15 g", "A20240028029", "6", 0⟩, ⟨"§ 15 j, stk. 2", "A20240028029", "179", 0⟩, ⟨"§ 16 a, stk. 3", "A20240028029", "184", 0⟩, ⟨"§ 16 a, stk. 3", "A20240028029", "188", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 14", "A20240028029 § 161", "repealed_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 17 a, stk. 1", "A20260068029", "59 a", 0⟩, ⟨"§ 17 d, stk. 2", "A20260068029", "9 c", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 14", "A20260080829", "62 a", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.A20200010829

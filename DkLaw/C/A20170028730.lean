import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20250105429
import DkLaw.D.A20260068029
import DkLaw.D.A20260097529

namespace DkLaw.C.A20170028730
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 13, stk. 5", "A20240028029", "70 f", 0⟩, ⟨"§ 13, stk. 5", "A20240028029", "70 g", 0⟩, ⟨"§ 14, stk. 4", "A20240028029", "70 g", 0⟩, ⟨"§ 14, stk. 5", "A20240028029", "75", 0⟩, ⟨"§ 22, stk. 4", "A20240028029", "70 f", 0⟩, ⟨"§ 22, stk. 4", "A20240028029", "70 g", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 13, stk. 5", "A20240028029 § 70 f", "missing_para"⟩, ⟨"§ 13, stk. 5", "A20240028029 § 70 g", "missing_para"⟩, ⟨"§ 14, stk. 4", "A20240028029 § 70 g", "missing_para"⟩, ⟨"§ 22, stk. 4", "A20240028029 § 70 f", "missing_para"⟩, ⟨"§ 22, stk. 4", "A20240028029 § 70 g", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 21, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 24", "A20260068029", "59 a", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 23, stk. 2", "A20260097529", "25", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

end DkLaw.C.A20170028730

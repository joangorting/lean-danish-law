import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260080829

namespace DkLaw.C.B20090066305
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240028029", "82", 0⟩, ⟨"§ 5, stk. 1", "A20240028029", "109", 3⟩, ⟨"§ 5, stk. 1", "A20240028029", "117 a", 0⟩, ⟨"§ 5, stk. 1", "A20240028029", "117 b", 1⟩, ⟨"§ 5, stk. 1", "A20240028029", "122 a", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "8", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "76", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "77", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "100", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "81 a", 0⟩, ⟨"§ 5, stk. 2", "A20240028029", "82", 0⟩, ⟨"§ 6", "A20240028029", "117", 1⟩, ⟨"§ 6", "A20240028029", "117 a", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20240028029 § 109, stk. 3", "stk_out_of_range"⟩, ⟨"§ 5, stk. 1", "A20240028029 § 117 a", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20240028029 § 117 b", "missing_para"⟩, ⟨"§ 5, stk. 1", "A20240028029 § 122 a", "missing_para"⟩, ⟨"§ 5, stk. 2", "A20240028029 § 81 a", "missing_para"⟩, ⟨"§ 6", "A20240028029 § 117 a", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20260080829", "82 a", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "2", 0⟩, ⟨"§ 5, stk. 1", "A20260080829", "122", 1⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20260080829 § 82 a", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20260080829 § 2", "repealed_para"⟩, ⟨"§ 5, stk. 1", "A20260080829 § 122", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

end DkLaw.C.B20090066305

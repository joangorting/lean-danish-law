import DkLaw.Basic
import DkLaw.D.A20200010829
import DkLaw.D.A20210006329
import DkLaw.D.A20240028029

namespace DkLaw.C.B20160078905
open DkLaw

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"§ 5", "A20200010829", "17 b", 0⟩, ⟨"§ 6", "A20200010829", "17 b", 0⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1", "A20210006329", "23 a", 0⟩, ⟨"§ 1", "A20210006329", "23 b", 0⟩, ⟨"§ 3", "A20210006329", "23 a", 0⟩, ⟨"§ 7", "A20210006329", "23 b", 1⟩, ⟨"§ 10", "A20210006329", "23 a", 2⟩, ⟨"§ 11, stk. 1", "A20210006329", "23 a", 2⟩, ⟨"§ 12, stk. 1", "A20210006329", "23 a", 2⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := [⟨"§ 1", "A20210006329 § 23 a", "repealed_para"⟩, ⟨"§ 3", "A20210006329 § 23 a", "repealed_para"⟩, ⟨"§ 10", "A20210006329 § 23 a", "repealed_para"⟩, ⟨"§ 11, stk. 1", "A20210006329 § 23 a", "repealed_para"⟩, ⟨"§ 12, stk. 1", "A20210006329 § 23 a", "repealed_para"⟩]
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 5", "A20240028029", "120", 1⟩, ⟨"§ 5", "A20240028029", "2", 0⟩, ⟨"§ 5", "A20240028029", "82", 0⟩, ⟨"§ 5", "A20240028029", "75 t", 0⟩, ⟨"§ 5", "A20240028029", "75 x", 0⟩, ⟨"§ 5", "A20240028029", "109", 3⟩, ⟨"§ 5", "A20240028029", "76", 0⟩, ⟨"§ 5", "A20240028029", "77", 0⟩, ⟨"§ 5", "A20240028029", "100", 0⟩, ⟨"§ 5", "A20240028029", "119", 0⟩, ⟨"§ 6", "A20240028029", "120", 1⟩, ⟨"§ 6", "A20240028029", "2", 0⟩, ⟨"§ 6", "A20240028029", "82", 0⟩, ⟨"§ 6", "A20240028029", "76", 0⟩, ⟨"§ 6", "A20240028029", "77", 0⟩, ⟨"§ 6", "A20240028029", "100", 0⟩, ⟨"§ 6", "A20240028029", "119", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 5", "A20240028029 § 75 t", "missing_para"⟩, ⟨"§ 5", "A20240028029 § 75 x", "missing_para"⟩, ⟨"§ 5", "A20240028029 § 109, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20160078905

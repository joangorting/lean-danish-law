import DkLaw.Basic
import DkLaw.D.A20180111529
import DkLaw.D.A20200010829
import DkLaw.D.A20210006329
import DkLaw.D.A20240028029
import DkLaw.D.A20250122129
import DkLaw.D.A20260045329
import DkLaw.D.A20260079329
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260062005
open DkLaw

def extRefs_A20180111529_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20180111529", "45 a", 0⟩]
def expectedExtFaults_A20180111529_0 : List ParaFault := []
theorem ext_verified_A20180111529_0 : checkExtParaRefsTo DkLaw.D.A20180111529.law extRefs_A20180111529_0 = expectedExtFaults_A20180111529_0 := by decide +kernel

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"§ 6, stk. 2", "A20200010829", "15 d", 0⟩, ⟨"§ 6, stk. 2", "A20200010829", "15 f", 0⟩, ⟨"§ 6, stk. 2", "A20200010829", "15 g", 0⟩, ⟨"§ 8, stk. 3", "A20200010829", "15 j", 0⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 1", "A20210006329", "14", 0⟩, ⟨"§ 4, stk. 3", "A20210006329", "203 a", 7⟩, ⟨"§ 18, stk. 2", "A20210006329", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20210006329", "34", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := [⟨"§ 4, stk. 3", "A20210006329 § 203 a", "missing_para"⟩]
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20240028029", "203 a", 4⟩, ⟨"§ 6, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 6, stk. 2", "A20240028029", "90", 0⟩, ⟨"§ 6, stk. 2", "A20240028029", "91", 0⟩, ⟨"§ 6, stk. 2", "A20240028029", "95", 0⟩, ⟨"§ 6, stk. 2", "A20240028029", "15", 0⟩, ⟨"§ 6, stk. 2", "A20240028029", "105 c", 0⟩, ⟨"§ 7, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "15", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "90", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "91", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "95", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "97 a", 0⟩, ⟨"§ 8, stk. 1", "A20240028029", "6", 0⟩, ⟨"§ 8, stk. 1", "A20240028029", "15", 0⟩, ⟨"§ 8, stk. 1", "A20240028029", "91", 0⟩, ⟨"§ 8, stk. 1", "A20240028029", "172", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "6", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "15", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "90", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "91", 0⟩, ⟨"§ 8, stk. 2", "A20240028029", "62", 2⟩, ⟨"§ 8, stk. 3", "A20240028029", "6", 0⟩, ⟨"§ 8, stk. 3", "A20240028029", "162", 0⟩, ⟨"§ 8, stk. 3", "A20240028029", "179", 0⟩, ⟨"§ 15", "A20240028029", "178", 0⟩, ⟨"§ 17", "A20240028029", "96", 0⟩, ⟨"§ 17", "A20240028029", "97", 0⟩, ⟨"§ 18, stk. 1", "A20240028029", "203 a", 4⟩, ⟨"§ 18, stk. 1", "A20240028029", "203 a", 1⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 4, stk. 3", "A20240028029 § 203 a", "missing_para"⟩, ⟨"§ 6, stk. 2", "A20240028029 § 105 c", "missing_para"⟩, ⟨"§ 18, stk. 1", "A20240028029 § 203 a", "missing_para"⟩, ⟨"§ 18, stk. 1", "A20240028029 § 203 a", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250122129", "12", 1⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 10", "A20260045329", "45", 9⟩, ⟨"§ 10", "A20260045329", "45", 4⟩, ⟨"§ 10", "A20260045329", "45", 8⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20260079329", "73 j", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "91", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "94", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "23", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "27 b", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "29", 0⟩, ⟨"§ 5, stk. 2", "A20260079329", "34", 0⟩, ⟨"§ 6, stk. 2", "A20260079329", "12", 1⟩, ⟨"§ 9", "A20260079329", "74 a", 0⟩, ⟨"§ 9", "A20260079329", "74 e", 0⟩, ⟨"§ 9", "A20260079329", "74 h", 0⟩, ⟨"§ 9", "A20260079329", "74 f", 0⟩, ⟨"§ 9", "A20260079329", "104", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 5, stk. 2", "A20260079329 § 73 j", "missing_para"⟩, ⟨"§ 5, stk. 2", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 5, stk. 2", "A20260079329 § 34", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 11", "A20260097029", "16", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260062005

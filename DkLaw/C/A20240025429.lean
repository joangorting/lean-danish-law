import DkLaw.Basic
import DkLaw.D.A20200010829
import DkLaw.D.A20240028029
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20250129429
import DkLaw.D.A20260045329
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029

namespace DkLaw.C.A20240025429
open DkLaw

def extRefs_A20200010829_0 : List ExtParaRef := [⟨"§ 17 a, stk. 2", "A20200010829", "4", 0⟩]
def expectedExtFaults_A20200010829_0 : List ParaFault := []
theorem ext_verified_A20200010829_0 : checkExtParaRefsTo DkLaw.D.A20200010829.law extRefs_A20200010829_0 = expectedExtFaults_A20200010829_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20240028029", "36", 3⟩, ⟨"§ 6, stk. 6", "A20240028029", "36", 1⟩, ⟨"§ 9, stk. 1", "A20240028029", "113", 2⟩, ⟨"§ 11, stk. 3", "A20240028029", "107", 0⟩, ⟨"§ 11, stk. 3", "A20240028029", "113", 2⟩, ⟨"§ 14, stk. 2", "A20240028029", "113", 3⟩, ⟨"§ 18 b, stk. 3", "A20240028029", "11", 4⟩, ⟨"§ 29", "A20240028029", "97", 0⟩, ⟨"§ 32, stk. 5", "A20240028029", "13", 4⟩, ⟨"§ 57, stk. 3", "A20240028029", "33 b", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 57, stk. 3", "A20240028029 § 33 b", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 44, stk. 2", "A20250105429", "7", 0⟩, ⟨"§ 53, stk. 2", "A20250105429", "7", 0⟩, ⟨"§ 54, stk. 5", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 6, stk. 5", "A20250122129", "13 d", 0⟩, ⟨"§ 9, stk. 1", "A20250122129", "12", 0⟩, ⟨"§ 9, stk. 2", "A20250122129", "24", 1⟩, ⟨"§ 12, stk. 2", "A20250122129", "12", 0⟩, ⟨"§ 17, stk. 2", "A20250122129", "12", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := [⟨"§ 6, stk. 5", "A20250122129 § 13 d", "repealed_para"⟩]
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 44, stk. 2", "A20250129429", "152", 0⟩, ⟨"§ 44, stk. 2", "A20250129429", "152 c", 0⟩, ⟨"§ 44, stk. 2", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 6, stk. 7", "A20260045329", "19 a", 0⟩, ⟨"§ 18", "A20260045329", "17 a", 0⟩, ⟨"§ 18", "A20260045329", "17 b", 0⟩, ⟨"§ 18", "A20260045329", "5", 0⟩, ⟨"§ 54, stk. 1", "A20260045329", "50", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := [⟨"§ 18", "A20260045329 § 17 b", "missing_para"⟩]
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 54, stk. 1", "A20260068029", "11 a", 0⟩, ⟨"§ 54, stk. 1", "A20260068029", "11 c", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 26 c, stk. 1", "A20260079329", "13 e", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 26 c, stk. 1", "A20260079329 § 13 e", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 26 c, stk. 1", "A20260080829", "88", 7⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 26 c, stk. 1", "A20260080829 § 88, stk. 7", "stk_out_of_range"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20260097029", "17", 3⟩, ⟨"§ 9, stk. 1", "A20260097029", "18", 2⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20240025429

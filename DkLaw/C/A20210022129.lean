import DkLaw.Basic
import DkLaw.D.A20240028029
import DkLaw.D.A20260045329
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260097029

namespace DkLaw.C.A20210022129
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20240028029", "123", 0⟩, ⟨"§ 3, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 7, stk. 2", "A20240028029", "123", 1⟩, ⟨"§ 30, stk. 3", "A20240028029", "120", 0⟩, ⟨"§ 30, stk. 3", "A20240028029", "126", 0⟩, ⟨"§ 30, stk. 11", "A20240028029", "109", 2⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260045329", "23 c", 0⟩, ⟨"§ 3, stk. 1", "A20260045329", "24 f", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260079329", "25", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "27 a", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "47", 4⟩, ⟨"§ 3, stk. 1", "A20260079329", "12", 2⟩, ⟨"§ 3, stk. 1", "A20260079329", "12", 3⟩, ⟨"§ 3, stk. 1", "A20260079329", "25 a", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "23", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "24", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "74 a", 2⟩, ⟨"§ 3, stk. 1", "A20260079329", "74 a", 3⟩, ⟨"§ 3, stk. 1", "A20260079329", "74 e", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "74 f", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "74 h", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "51", 2⟩, ⟨"§ 3, stk. 1", "A20260079329", "52", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "64", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "64 a", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "65", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "68", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "69 j", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "69 t", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "22", 0⟩, ⟨"§ 3, stk. 1", "A20260079329", "34", 0⟩, ⟨"§ 30, stk. 8", "A20260079329", "89", 1⟩, ⟨"§ 30, stk. 9", "A20260079329", "89", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20260079329 § 25", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 47", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 23", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 24", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 51", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 52", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 64", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 64 a", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 65", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 68", "missing_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 22", "repealed_para"⟩, ⟨"§ 3, stk. 1", "A20260079329 § 34", "repealed_para"⟩]
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260080829", "52 a", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "52 e", 0⟩, ⟨"§ 3, stk. 1", "A20260080829", "55", 1⟩, ⟨"§ 3, stk. 1", "A20260080829", "55", 2⟩, ⟨"§ 3, stk. 1", "A20260080829", "52 j", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := [⟨"§ 3, stk. 1", "A20260080829 § 52 j", "missing_para"⟩]
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260097029", "16", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "48", 0⟩, ⟨"§ 3, stk. 1", "A20260097029", "26 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.A20210022129

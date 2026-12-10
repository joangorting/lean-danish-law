import DkLaw.Basic
import DkLaw.D.A20170100229
import DkLaw.D.A20240015229
import DkLaw.D.A20240028029
import DkLaw.D.A20240033529
import DkLaw.D.A20240090729
import DkLaw.D.A20240124329
import DkLaw.D.A20250105429
import DkLaw.D.A20260080729
import DkLaw.D.A20260080829
import DkLaw.D.A20260097529
import DkLaw.D.B20260003805

namespace DkLaw.C.B20260053205
open DkLaw

def extRefs_A20170100229_0 : List ExtParaRef := [⟨"§ 42", "A20170100229", "8", 0⟩, ⟨"§ 42", "A20170100229", "2 b", 0⟩, ⟨"§ 42", "A20170100229", "2 a", 0⟩]
def expectedExtFaults_A20170100229_0 : List ParaFault := []
theorem ext_verified_A20170100229_0 : checkExtParaRefsTo DkLaw.D.A20170100229.law extRefs_A20170100229_0 = expectedExtFaults_A20170100229_0 := by decide +kernel

def extRefs_A20240015229_0 : List ExtParaRef := [⟨"§ 37, stk. 4", "A20240015229", "7", 0⟩, ⟨"§ 37, stk. 4", "A20240015229", "7", 1⟩]
def expectedExtFaults_A20240015229_0 : List ParaFault := []
theorem ext_verified_A20240015229_0 : checkExtParaRefsTo DkLaw.D.A20240015229.law extRefs_A20240015229_0 = expectedExtFaults_A20240015229_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 16, stk. 1", "A20240028029", "126", 0⟩, ⟨"§ 16, stk. 1", "A20240028029", "136", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"§ 42", "A20240033529", "42", 0⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

def extRefs_A20240090729_0 : List ExtParaRef := [⟨"§ 38, stk. 2", "A20240090729", "17 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240090729", "17 b", 3⟩]
def expectedExtFaults_A20240090729_0 : List ParaFault := []
theorem ext_verified_A20240090729_0 : checkExtParaRefsTo DkLaw.D.A20240090729.law extRefs_A20240090729_0 = expectedExtFaults_A20240090729_0 := by decide +kernel

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 22, stk. 3", "A20240124329", "10 a", 0⟩, ⟨"§ 22, stk. 3", "A20240124329", "12 a", 0⟩, ⟨"§ 22, stk. 3", "A20240124329", "29 a", 0⟩, ⟨"§ 23, stk. 6", "A20240124329", "10 a", 0⟩, ⟨"§ 23, stk. 6", "A20240124329", "12 a", 0⟩, ⟨"§ 23, stk. 6", "A20240124329", "29 a", 0⟩, ⟨"§ 23, stk. 8", "A20240124329", "10 a", 0⟩, ⟨"§ 23, stk. 8", "A20240124329", "12 a", 0⟩, ⟨"§ 23, stk. 8", "A20240124329", "29 a", 0⟩, ⟨"§ 24, stk. 1", "A20240124329", "15 a", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20250105429", "4", 0⟩, ⟨"§ 19, stk. 1", "A20250105429", "3", 0⟩, ⟨"§ 20, stk. 1", "A20250105429", "3", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260080729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080729", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260080729", "2 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260080729", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "3 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260080729", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20260080729", "17", 9⟩, ⟨"Indledning (hjemmel)", "A20260080729", "19", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "21", 1⟩, ⟨"Indledning (hjemmel)", "A20260080729", "21", 3⟩, ⟨"Indledning (hjemmel)", "A20260080729", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20260080729", "33", 0⟩]
def expectedExtFaults_A20260080729_0 : List ParaFault := []
theorem ext_verified_A20260080729_0 : checkExtParaRefsTo DkLaw.D.A20260080729.law extRefs_A20260080729_0 = expectedExtFaults_A20260080729_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 40", "A20260080829", "61", 2⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260097529_0 : List ExtParaRef := [⟨"§ 51", "A20260097529", "4", 0⟩, ⟨"§ 63", "A20260097529", "4", 0⟩]
def expectedExtFaults_A20260097529_0 : List ParaFault := []
theorem ext_verified_A20260097529_0 : checkExtParaRefsTo DkLaw.D.A20260097529.law extRefs_A20260097529_0 = expectedExtFaults_A20260097529_0 := by decide +kernel

def extRefs_B20260003805_0 : List ExtParaRef := [⟨"§ 21, stk. 1", "B20260003805", "3", 1⟩, ⟨"§ 21, stk. 1", "B20260003805", "4", 0⟩]
def expectedExtFaults_B20260003805_0 : List ParaFault := []
theorem ext_verified_B20260003805_0 : checkExtParaRefsTo DkLaw.D.B20260003805.law extRefs_B20260003805_0 = expectedExtFaults_B20260003805_0 := by decide +kernel

end DkLaw.C.B20260053205

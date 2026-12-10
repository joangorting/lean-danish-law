import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20250122129
import DkLaw.D.A20260079329
import DkLaw.D.A20260080829
import DkLaw.D.A20260095329

namespace DkLaw.C.A20240102129
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 5, stk. 2", "A20250105429", "7", 0⟩, ⟨"§ 10, stk. 12", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250122129_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250122129", "3", 0⟩]
def expectedExtFaults_A20250122129_0 : List ParaFault := []
theorem ext_verified_A20250122129_0 : checkExtParaRefsTo DkLaw.D.A20250122129.law extRefs_A20250122129_0 = expectedExtFaults_A20250122129_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260079329", "5", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260080829_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20260080829", "62", 0⟩]
def expectedExtFaults_A20260080829_0 : List ParaFault := []
theorem ext_verified_A20260080829_0 : checkExtParaRefsTo DkLaw.D.A20260080829.law extRefs_A20260080829_0 = expectedExtFaults_A20260080829_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 3, stk. 2", "A20260095329", "8", 0⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 b", 0⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 c", 1⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 c", 0⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 e", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "9", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "9 c", 1⟩, ⟨"§ 3, stk. 4", "A20260095329", "9", 0⟩, ⟨"§ 3, stk. 4", "A20260095329", "9 c", 1⟩, ⟨"§ 3, stk. 4", "A20260095329", "9 m", 0⟩, ⟨"§ 3, stk. 4", "A20260095329", "9 n", 0⟩, ⟨"§ 7, stk. 4", "A20260095329", "22", 0⟩, ⟨"§ 7, stk. 5", "A20260095329", "22", 0⟩, ⟨"§ 7, stk. 10", "A20260095329", "7", 3⟩, ⟨"§ 7 a, stk. 2", "A20260095329", "17 a", 1⟩, ⟨"§ 7 a, stk. 2", "A20260095329", "17 a", 2⟩, ⟨"§ 7 a, stk. 3", "A20260095329", "17 a", 1⟩, ⟨"§ 7 a, stk. 3", "A20260095329", "17 a", 2⟩, ⟨"§ 7 a, stk. 4", "A20260095329", "17 a", 1⟩, ⟨"§ 7 a, stk. 4", "A20260095329", "17 a", 2⟩, ⟨"§ 7 a, stk. 5", "A20260095329", "17 a", 1⟩, ⟨"§ 7 a, stk. 5", "A20260095329", "17 a", 2⟩, ⟨"§ 9, stk. 1", "A20260095329", "17 a", 1⟩, ⟨"§ 9, stk. 1", "A20260095329", "17 a", 2⟩, ⟨"§ 9 b, stk. 1", "A20260095329", "10", 0⟩, ⟨"§ 9 b, stk. 2", "A20260095329", "21 b", 0⟩, ⟨"§ 9 b, stk. 4", "A20260095329", "10", 0⟩, ⟨"§ 9 b, stk. 4", "A20260095329", "19", 2⟩, ⟨"§ 9 b, stk. 4", "A20260095329", "11", 2⟩, ⟨"§ 10, stk. 6", "A20260095329", "22", 0⟩, ⟨"§ 10, stk. 7", "A20260095329", "22", 0⟩, ⟨"§ 10 b, stk. 1", "A20260095329", "10", 0⟩, ⟨"§ 10 b, stk. 2", "A20260095329", "21 b", 0⟩, ⟨"§ 10 b, stk. 4", "A20260095329", "10", 0⟩, ⟨"§ 10 b, stk. 4", "A20260095329", "19", 2⟩, ⟨"§ 10 b, stk. 4", "A20260095329", "11", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20240102129

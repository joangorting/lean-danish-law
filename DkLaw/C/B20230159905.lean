import DkLaw.Basic
import DkLaw.D.A20240116229
import DkLaw.D.A20240124429
import DkLaw.D.A20250105429
import DkLaw.D.A20250105929
import DkLaw.D.B20220111505
import DkLaw.D.B20220111605

namespace DkLaw.C.B20230159905
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 26, stk. 6", "A20240116229", "11", 1⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

def extRefs_A20240124429_0 : List ExtParaRef := [⟨"§ 16, stk. 4", "A20240124429", "4 a", 0⟩, ⟨"§ 27, stk. 6", "A20240124429", "8 c", 2⟩]
def expectedExtFaults_A20240124429_0 : List ParaFault := []
theorem ext_verified_A20240124429_0 : checkExtParaRefsTo DkLaw.D.A20240124429.law extRefs_A20240124429_0 = expectedExtFaults_A20240124429_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20250105429", "3", 1⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250105929_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "A20250105929", "1", 0⟩, ⟨"§ 8, stk. 4", "A20250105929", "2", 0⟩]
def expectedExtFaults_A20250105929_0 : List ParaFault := []
theorem ext_verified_A20250105929_0 : checkExtParaRefsTo DkLaw.D.A20250105929.law extRefs_A20250105929_0 = expectedExtFaults_A20250105929_0 := by decide +kernel

def extRefs_B20220111505_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "B20220111505", "10", 0⟩, ⟨"§ 8, stk. 4", "B20220111505", "11", 0⟩]
def expectedExtFaults_B20220111505_0 : List ParaFault := []
theorem ext_verified_B20220111505_0 : checkExtParaRefsTo DkLaw.D.B20220111505.law extRefs_B20220111505_0 = expectedExtFaults_B20220111505_0 := by decide +kernel

def extRefs_B20220111605_0 : List ExtParaRef := [⟨"§ 8, stk. 4", "B20220111605", "15", 0⟩, ⟨"§ 8, stk. 5", "B20220111605", "1", 1⟩]
def expectedExtFaults_B20220111605_0 : List ParaFault := []
theorem ext_verified_B20220111605_0 : checkExtParaRefsTo DkLaw.D.B20220111605.law extRefs_B20220111605_0 = expectedExtFaults_B20220111605_0 := by decide +kernel

end DkLaw.C.B20230159905

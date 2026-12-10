import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20250105429
import DkLaw.D.A20250150029
import DkLaw.D.A20260068029
import DkLaw.D.A20260079329
import DkLaw.D.A20260095329

namespace DkLaw.C.B20250134005
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240101429", "8", 2⟩, ⟨"§ 1, stk. 2", "A20240101429", "7 a", 1⟩, ⟨"§ 1, stk. 3", "A20240101429", "8", 3⟩, ⟨"§ 1, stk. 3", "A20240101429", "8", 4⟩, ⟨"§ 1, stk. 6", "A20240101429", "3", 0⟩, ⟨"§ 7, stk. 2", "A20240101429", "8 a", 0⟩, ⟨"§ 7, stk. 3", "A20240101429", "8 a", 0⟩, ⟨"§ 7, stk. 4", "A20240101429", "8 a", 0⟩, ⟨"§ 7, stk. 5", "A20240101429", "8 a", 0⟩, ⟨"§ 13, stk. 13", "A20240101429", "8 a", 0⟩, ⟨"§ 31, stk. 1", "A20240101429", "7 a", 1⟩, ⟨"§ 31, stk. 1", "A20240101429", "8", 3⟩, ⟨"§ 31, stk. 1", "A20240101429", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240101429", "7 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240101429", "8", 6⟩, ⟨"Indledning (hjemmel)", "A20240101429", "22", 8⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 13, stk. 12", "A20250105429", "7", 0⟩, ⟨"§ 38, stk. 8", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 18, stk. 5", "A20250150029", "7", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 28, stk. 1", "A20260068029", "11", 0⟩, ⟨"§ 28, stk. 1", "A20260068029", "11 b", 0⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 37", "A20260079329", "95", 0⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "53 b", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 4, stk. 1", "A20260095329", "53 a", 2⟩, ⟨"§ 4, stk. 2", "A20260095329", "7", 0⟩, ⟨"§ 12, stk. 1", "A20260095329", "10", 0⟩, ⟨"§ 12, stk. 3", "A20260095329", "10", 0⟩, ⟨"§ 12, stk. 3", "A20260095329", "19", 2⟩, ⟨"§ 12, stk. 3", "A20260095329", "11", 2⟩, ⟨"§ 15, stk. 1", "A20260095329", "10", 0⟩, ⟨"§ 15, stk. 3", "A20260095329", "10", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20250134005

import DkLaw.Basic
import DkLaw.D.A20240101429
import DkLaw.D.A20260066729
import DkLaw.D.A20260095329

namespace DkLaw.C.B20210197005
open DkLaw

def extRefs_A20240101429_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20240101429", "5", 3⟩, ⟨"§ 10, stk. 1", "A20240101429", "5", 2⟩, ⟨"§ 10, stk. 1", "A20240101429", "5", 3⟩, ⟨"§ 13", "A20240101429", "1", 1⟩, ⟨"§ 14, stk. 2", "A20240101429", "9", 0⟩, ⟨"§ 20, stk. 1", "A20240101429", "9", 0⟩, ⟨"§ 21, stk. 1", "A20240101429", "3", 0⟩, ⟨"§ 22, stk. 1", "A20240101429", "3", 0⟩, ⟨"§ 23", "A20240101429", "3", 0⟩, ⟨"§ 25", "A20240101429", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20240101429", "6", 0⟩]
def expectedExtFaults_A20240101429_0 : List ParaFault := []
theorem ext_verified_A20240101429_0 : checkExtParaRefsTo DkLaw.D.A20240101429.law extRefs_A20240101429_0 = expectedExtFaults_A20240101429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 32", "A20260066729", "5", 0⟩, ⟨"§ 32", "A20260066729", "7", 0⟩, ⟨"§ 33", "A20260066729", "5", 0⟩, ⟨"§ 33", "A20260066729", "7", 0⟩, ⟨"§ 34, stk. 1", "A20260066729", "5", 0⟩, ⟨"§ 34, stk. 1", "A20260066729", "7", 0⟩, ⟨"§ 36", "A20260066729", "15", 1⟩, ⟨"§ 36", "A20260066729", "15", 2⟩, ⟨"§ 37, stk. 3", "A20260066729", "35", 0⟩, ⟨"§ 38, stk. 4", "A20260066729", "44", 2⟩, ⟨"§ 38, stk. 4", "A20260066729", "44", 3⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "42 a", 1⟩, ⟨"§ 3, stk. 1", "A20260095329", "42 a", 5⟩, ⟨"§ 3, stk. 2", "A20260095329", "42 a", 5⟩, ⟨"§ 3, stk. 3", "A20260095329", "7", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "8", 1⟩, ⟨"§ 3, stk. 3", "A20260095329", "8", 2⟩, ⟨"§ 3, stk. 3", "A20260095329", "26 c", 0⟩, ⟨"§ 3, stk. 3", "A20260095329", "21 b", 1⟩, ⟨"§ 3, stk. 3", "A20260095329", "31", 0⟩, ⟨"§ 10, stk. 1", "A20260095329", "46", 8⟩, ⟨"§ 11, stk. 1", "A20260095329", "33", 4⟩, ⟨"§ 22, stk. 4", "A20260095329", "59", 3⟩, ⟨"§ 22, stk. 4", "A20260095329", "25 a", 2⟩, ⟨"§ 22, stk. 4", "A20260095329", "32", 0⟩, ⟨"§ 40, stk. 3", "A20260095329", "42 c", 1⟩, ⟨"§ 40, stk. 3", "A20260095329", "42 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "42 i", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20210197005

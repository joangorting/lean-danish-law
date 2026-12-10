import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20250105429
import DkLaw.D.A20260095329

namespace DkLaw.C.A20260046629
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20240025429", "45", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260095329", "7", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "8", 0⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 b", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 c", 3⟩, ⟨"§ 2, stk. 1", "A20260095329", "9 c", 2⟩, ⟨"§ 2, stk. 2", "A20260095329", "9", 1⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 c", 1⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20260046629

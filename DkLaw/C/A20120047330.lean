import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260045329

namespace DkLaw.C.A20120047330
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260045329", "23 c", 0⟩, ⟨"§ 1, stk. 2", "A20260045329", "23 c", 0⟩, ⟨"§ 7", "A20260045329", "35", 0⟩, ⟨"§ 7", "A20260045329", "37", 0⟩, ⟨"§ 7", "A20260045329", "39", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

end DkLaw.C.A20120047330

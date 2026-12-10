import DkLaw.Basic
import DkLaw.D.A20250105429
import DkLaw.D.A20260045329
import DkLaw.D.A20260095329

namespace DkLaw.C.A20260044829
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 18 a, stk. 1", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

def extRefs_A20260045329_0 : List ExtParaRef := [⟨"§ 2 c", "A20260045329", "16", 1⟩, ⟨"§ 2 c", "A20260045329", "16", 2⟩, ⟨"§ 2 d, stk. 1", "A20260045329", "24 c", 0⟩]
def expectedExtFaults_A20260045329_0 : List ParaFault := []
theorem ext_verified_A20260045329_0 : checkExtParaRefsTo DkLaw.D.A20260045329.law extRefs_A20260045329_0 = expectedExtFaults_A20260045329_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2 b", "A20260095329", "9 i", 0⟩, ⟨"§ 2 c", "A20260095329", "7", 0⟩, ⟨"§ 2 c", "A20260095329", "8", 0⟩, ⟨"§ 2 c", "A20260095329", "9", 1⟩, ⟨"§ 2 c", "A20260095329", "9 b", 0⟩, ⟨"§ 2 c", "A20260095329", "9 c", 1⟩, ⟨"§ 2 c", "A20260095329", "9 c", 2⟩, ⟨"§ 2 c", "A20260095329", "9 e", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 a", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 i", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 c", 4⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 d", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 f", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 c", 1⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 m", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 n", 0⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "9 q", 2⟩, ⟨"§ 2 d, stk. 1", "A20260095329", "1", 0⟩, ⟨"§ 14, stk. 4", "A20260095329", "9 j", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.A20260044829

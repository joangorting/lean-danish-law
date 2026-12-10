import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250105429

namespace DkLaw.C.A20140102229
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 33, stk. 3", "A20140045929", "5", 1⟩, ⟨"§ 33, stk. 3", "A20140045929", "5", 2⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 24 a, stk. 2", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

end DkLaw.C.A20140102229

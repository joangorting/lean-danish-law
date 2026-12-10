import DkLaw.Basic
import DkLaw.D.A20250105429

namespace DkLaw.C.B20140041005
open DkLaw

def extRefs_A20250105429_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20250105429", "7", 0⟩, ⟨"§ 4, stk. 3", "A20250105429", "7", 0⟩]
def expectedExtFaults_A20250105429_0 : List ParaFault := []
theorem ext_verified_A20250105429_0 : checkExtParaRefsTo DkLaw.D.A20250105429.law extRefs_A20250105429_0 = expectedExtFaults_A20250105429_0 := by decide +kernel

end DkLaw.C.B20140041005

import DkLaw.Basic
import DkLaw.D.A20240113329

namespace DkLaw.C.B20160006405
open DkLaw

def extRefs_A20240113329_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20240113329", "7", 1⟩, ⟨"§ 1, stk. 3", "A20240113329", "9", 1⟩, ⟨"§ 10, stk. 1", "A20240113329", "8", 0⟩]
def expectedExtFaults_A20240113329_0 : List ParaFault := []
theorem ext_verified_A20240113329_0 : checkExtParaRefsTo DkLaw.D.A20240113329.law extRefs_A20240113329_0 = expectedExtFaults_A20240113329_0 := by decide +kernel

end DkLaw.C.B20160006405

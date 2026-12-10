import DkLaw.Basic
import DkLaw.D.A20240124329

namespace DkLaw.C.A19930042430
open DkLaw

def extRefs_A20240124329_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20240124329", "30", 0⟩, ⟨"§ 3, stk. 2", "A20240124329", "39", 0⟩, ⟨"§ 4, stk. 2", "A20240124329", "30", 0⟩, ⟨"§ 4, stk. 2", "A20240124329", "39", 0⟩, ⟨"§ 6, stk. 3", "A20240124329", "10", 0⟩]
def expectedExtFaults_A20240124329_0 : List ParaFault := []
theorem ext_verified_A20240124329_0 : checkExtParaRefsTo DkLaw.D.A20240124329.law extRefs_A20240124329_0 = expectedExtFaults_A20240124329_0 := by decide +kernel

end DkLaw.C.A19930042430

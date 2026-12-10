import DkLaw.Basic
import DkLaw.D.A20240092329

namespace DkLaw.C.B20250142605
open DkLaw

def extRefs_A20240092329_0 : List ExtParaRef := [⟨"§ 1", "A20240092329", "12", 0⟩, ⟨"§ 2, stk. 1", "A20240092329", "46", 1⟩, ⟨"§ 4, stk. 2", "A20240092329", "50", 0⟩]
def expectedExtFaults_A20240092329_0 : List ParaFault := []
theorem ext_verified_A20240092329_0 : checkExtParaRefsTo DkLaw.D.A20240092329.law extRefs_A20240092329_0 = expectedExtFaults_A20240092329_0 := by decide +kernel

end DkLaw.C.B20250142605

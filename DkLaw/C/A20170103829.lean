import DkLaw.Basic
import DkLaw.D.A20260038329

namespace DkLaw.C.A20170103829
open DkLaw

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20260038329", "6", 0⟩, ⟨"§ 25, stk. 2", "A20260038329", "8", 0⟩, ⟨"§ 25, stk. 2", "A20260038329", "16", 0⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.A20170103829

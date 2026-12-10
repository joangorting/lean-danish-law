import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20230158205
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 8", "A20260043229", "10", 0⟩, ⟨"§ 29, stk. 1", "A20260043229", "348", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20230158205

import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20070067405
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "16 b", 1⟩, ⟨"§ 2, stk. 1", "A20260043229", "152 c", 1⟩, ⟨"§ 4, stk. 2", "A20260043229", "16 f", 3⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20070067405

import DkLaw.Basic
import DkLaw.D.A20140045929

namespace DkLaw.C.B20260069205
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 20, stk. 3", "A20140045929", "5", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

end DkLaw.C.B20260069205

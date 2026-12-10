import DkLaw.Basic
import DkLaw.D.A20140045929

namespace DkLaw.C.A20240133529
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 16, stk. 6", "A20140045929", "5", 1⟩, ⟨"§ 16, stk. 6", "A20140045929", "5", 2⟩, ⟨"§ 16, stk. 6", "A20140045929", "9 a", 0⟩, ⟨"§ 16, stk. 6", "A20140045929", "9 b", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

end DkLaw.C.A20240133529

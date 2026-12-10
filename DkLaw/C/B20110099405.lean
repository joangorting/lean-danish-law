import DkLaw.Basic
import DkLaw.D.A20140045929

namespace DkLaw.C.B20110099405
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20140045929", "9 b", 0⟩, ⟨"§ 2, stk. 2", "A20140045929", "9 a", 0⟩, ⟨"§ 5", "A20140045929", "7", 1⟩, ⟨"§ 5", "A20140045929", "3", 0⟩, ⟨"§ 5", "A20140045929", "4", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

end DkLaw.C.B20110099405

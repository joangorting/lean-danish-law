import DkLaw.Basic
import DkLaw.D.A20240116229

namespace DkLaw.C.B20100008405
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240116229", "95", 1⟩, ⟨"§ 1, stk. 3", "A20240116229", "95", 1⟩, ⟨"§ 1, stk. 4", "A20240116229", "95", 1⟩, ⟨"Indledning (hjemmel)", "A20240116229", "95", 3⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := []
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

end DkLaw.C.B20100008405

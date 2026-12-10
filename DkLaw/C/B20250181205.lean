import DkLaw.Basic
import DkLaw.D.A20160115629

namespace DkLaw.C.B20250181205
open DkLaw

def extRefs_A20160115629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20160115629", "19", 1⟩, ⟨"§ 1, stk. 3", "A20160115629", "19", 3⟩, ⟨"Indledning (hjemmel)", "A20160115629", "19", 5⟩]
def expectedExtFaults_A20160115629_0 : List ParaFault := []
theorem ext_verified_A20160115629_0 : checkExtParaRefsTo DkLaw.D.A20160115629.law extRefs_A20160115629_0 = expectedExtFaults_A20160115629_0 := by decide +kernel

end DkLaw.C.B20250181205

import DkLaw.Basic
import DkLaw.D.A20260046429

namespace DkLaw.C.B20170117405
open DkLaw

def extRefs_A20260046429_0 : List ExtParaRef := [⟨"§ 2", "A20260046429", "188", 1⟩]
def expectedExtFaults_A20260046429_0 : List ParaFault := []
theorem ext_verified_A20260046429_0 : checkExtParaRefsTo DkLaw.D.A20260046429.law extRefs_A20260046429_0 = expectedExtFaults_A20260046429_0 := by decide +kernel

end DkLaw.C.B20170117405

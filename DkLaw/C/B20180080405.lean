import DkLaw.Basic
import DkLaw.D.A20250122829

namespace DkLaw.C.B20180080405
open DkLaw

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250122829", "1", 0⟩, ⟨"Indledning (hjemmel)", "A20250122829", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20250122829", "64", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20180080405

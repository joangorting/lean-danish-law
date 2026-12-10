import DkLaw.Basic
import DkLaw.D.A20260064129

namespace DkLaw.C.B20260016205
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064129", "111 a", 0⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

end DkLaw.C.B20260016205

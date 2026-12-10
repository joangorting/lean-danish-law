import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20180087705
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260011829", "121", 1⟩, ⟨"§ 1, stk. 4", "A20260011829", "28", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "122 a", 4⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20180087705

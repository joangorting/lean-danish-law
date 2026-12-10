import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250084205
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260011829", "43", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "43", 12⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250084205

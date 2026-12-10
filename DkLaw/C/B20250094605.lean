import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250094605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "95", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250094605

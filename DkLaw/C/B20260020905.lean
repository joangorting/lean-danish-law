import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260020905
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 15⟩, ⟨"Indledning (hjemmel)", "A20260011829", "134 e", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260020905

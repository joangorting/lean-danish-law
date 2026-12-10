import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250053205
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "84", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250053205

import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20110055105
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "70", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "82", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "84", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "85", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "86", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 8⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20110055105

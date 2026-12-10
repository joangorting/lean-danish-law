import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20080100605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "70", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 8⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260011829 § 73", "repealed_para"⟩]
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20080100605

import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20260102605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "43", 4⟩, ⟨"§ 5", "A20260011829", "43", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "43", 11⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 16⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20260102605

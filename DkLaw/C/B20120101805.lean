import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20120101805
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 1", "A20260011829", "123", 1⟩, ⟨"§ 3", "A20260011829", "123", 3⟩, ⟨"§ 3", "A20260011829", "123", 4⟩, ⟨"§ 4", "A20260011829", "123", 3⟩, ⟨"§ 4", "A20260011829", "123", 4⟩, ⟨"§ 4", "A20260011829", "123", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "123", 5⟩, ⟨"Indledning (hjemmel)", "A20260011829", "124", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20120101805

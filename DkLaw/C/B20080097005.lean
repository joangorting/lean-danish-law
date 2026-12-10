import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20080097005
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260011829", "52", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "49", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "51", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20080097005

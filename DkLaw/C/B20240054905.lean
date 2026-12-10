import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20240054905
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20260011829", "92 a", 2⟩, ⟨"§ 4, stk. 1", "A20260011829", "92 c", 1⟩, ⟨"§ 4, stk. 2", "A20260011829", "92 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "92 c", 3⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20240054905

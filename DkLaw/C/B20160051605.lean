import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20160051605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260011829", "118", 10⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 2⟩, ⟨"Indledning (hjemmel)", "A20260011829", "68", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 8⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20160051605

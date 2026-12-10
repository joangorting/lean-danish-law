import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20130115605
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260011829", "42", 5⟩, ⟨"§ 4, stk. 2", "A20260011829", "5", 0⟩, ⟨"§ 4, stk. 3", "A20260011829", "42", 5⟩, ⟨"§ 4, stk. 3", "A20260011829", "5", 0⟩, ⟨"§ 4, stk. 4", "A20260011829", "42", 5⟩, ⟨"§ 5, stk. 3", "A20260011829", "18", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 1⟩, ⟨"Indledning (hjemmel)", "A20260011829", "95", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 7⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20130115605

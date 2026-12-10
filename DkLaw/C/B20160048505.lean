import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20160048505
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 15, stk. 4", "A20260011829", "43", 0⟩, ⟨"§ 17, stk. 6", "A20260011829", "32", 2⟩, ⟨"§ 21, stk. 2", "A20260011829", "118", 10⟩, ⟨"Indledning (hjemmel)", "A20260011829", "32", 3⟩, ⟨"Indledning (hjemmel)", "A20260011829", "70", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 8⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20160048505

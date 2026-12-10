import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20230000305
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260011829", "42", 0⟩, ⟨"§ 2, stk. 1", "A20260011829", "43", 3⟩, ⟨"§ 2, stk. 1", "A20260011829", "43", 4⟩, ⟨"§ 2, stk. 1", "A20260011829", "43", 5⟩, ⟨"§ 2, stk. 1", "A20260011829", "43", 6⟩, ⟨"Indledning (hjemmel)", "A20260011829", "43", 8⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 13⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20230000305

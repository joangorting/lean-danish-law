import DkLaw.Basic
import DkLaw.D.A20260011829

namespace DkLaw.C.B20180020005
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260011829", "43", 1⟩, ⟨"§ 4, stk. 5", "A20260011829", "43", 2⟩, ⟨"§ 4, stk. 5", "A20260011829", "43", 4⟩, ⟨"Indledning (hjemmel)", "A20260011829", "43", 10⟩, ⟨"Indledning (hjemmel)", "A20260011829", "118", 9⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20180020005

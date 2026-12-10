import DkLaw.Basic
import DkLaw.D.A20260065829

namespace DkLaw.C.B20260084305
open DkLaw

def extRefs_A20260065829_0 : List ExtParaRef := [⟨"§ 1", "A20260065829", "45", 3⟩, ⟨"Indledning (hjemmel)", "A20260065829", "45", 6⟩]
def expectedExtFaults_A20260065829_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260065829 § 45, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260065829_0 : checkExtParaRefsTo DkLaw.D.A20260065829.law extRefs_A20260065829_0 = expectedExtFaults_A20260065829_0 := by decide +kernel

end DkLaw.C.B20260084305

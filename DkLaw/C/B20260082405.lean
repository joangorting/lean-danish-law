import DkLaw.Basic
import DkLaw.D.A20190079129

namespace DkLaw.C.B20260082405
open DkLaw

def extRefs_A20190079129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190079129", "5 a", 6⟩]
def expectedExtFaults_A20190079129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190079129 § 5 a, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20190079129_0 : checkExtParaRefsTo DkLaw.D.A20190079129.law extRefs_A20190079129_0 = expectedExtFaults_A20190079129_0 := by decide +kernel

end DkLaw.C.B20260082405

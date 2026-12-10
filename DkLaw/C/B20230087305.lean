import DkLaw.Basic
import DkLaw.D.A20250118229

namespace DkLaw.C.B20230087305
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250118229", "42", 10⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250118229 § 42, stk. 10", "stk_out_of_range"⟩]
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

end DkLaw.C.B20230087305

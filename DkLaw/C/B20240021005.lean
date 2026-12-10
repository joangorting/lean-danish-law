import DkLaw.Basic
import DkLaw.D.A19360011630

namespace DkLaw.C.B20240021005
open DkLaw

def extRefs_A19360011630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A19360011630", "8", 3⟩]
def expectedExtFaults_A19360011630_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A19360011630 § 8, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A19360011630_0 : checkExtParaRefsTo DkLaw.D.A19360011630.law extRefs_A19360011630_0 = expectedExtFaults_A19360011630_0 := by decide +kernel

end DkLaw.C.B20240021005

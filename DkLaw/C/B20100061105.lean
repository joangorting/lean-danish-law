import DkLaw.Basic
import DkLaw.D.A20260064429

namespace DkLaw.C.B20100061105
open DkLaw

def extRefs_A20260064429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260064429", "46", 2⟩, ⟨"Indledning (hjemmel)", "A20260064429", "47", 4⟩, ⟨"Indledning (hjemmel)", "A20260064429", "82", 0⟩]
def expectedExtFaults_A20260064429_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260064429 § 47, stk. 4", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260064429 § 82", "missing_para"⟩]
theorem ext_verified_A20260064429_0 : checkExtParaRefsTo DkLaw.D.A20260064429.law extRefs_A20260064429_0 = expectedExtFaults_A20260064429_0 := by decide +kernel

end DkLaw.C.B20100061105

import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20100142005
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260095329", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20260095329", "4", 4⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260095329 § 4, stk. 3", "stk_out_of_range"⟩, ⟨"Indledning (hjemmel)", "A20260095329 § 4, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20100142005

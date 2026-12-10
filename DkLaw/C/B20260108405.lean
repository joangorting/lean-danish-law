import DkLaw.Basic
import DkLaw.D.A20220032430

namespace DkLaw.C.B20260108405
open DkLaw

def extRefs_A20220032430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220032430", "1", 3⟩]
def expectedExtFaults_A20220032430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220032430 § 1, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20220032430_0 : checkExtParaRefsTo DkLaw.D.A20220032430.law extRefs_A20220032430_0 = expectedExtFaults_A20220032430_0 := by decide +kernel

end DkLaw.C.B20260108405

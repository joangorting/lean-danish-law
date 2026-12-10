import DkLaw.Basic
import DkLaw.D.A20220032430
import DkLaw.D.A20260095329

namespace DkLaw.C.B20240131005
open DkLaw

def extRefs_A20220032430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220032430", "29", 3⟩]
def expectedExtFaults_A20220032430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20220032430 § 29, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20220032430_0 : checkExtParaRefsTo DkLaw.D.A20220032430.law extRefs_A20220032430_0 = expectedExtFaults_A20220032430_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1", "A20260095329", "7", 0⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20240131005

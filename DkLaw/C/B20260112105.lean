import DkLaw.Basic
import DkLaw.D.A20220032430

namespace DkLaw.C.B20260112105
open DkLaw

def extRefs_A20220032430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220032430", "30", 6⟩]
def expectedExtFaults_A20220032430_0 : List ParaFault := []
theorem ext_verified_A20220032430_0 : checkExtParaRefsTo DkLaw.D.A20220032430.law extRefs_A20220032430_0 = expectedExtFaults_A20220032430_0 := by decide +kernel

end DkLaw.C.B20260112105

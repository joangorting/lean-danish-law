import DkLaw.Basic
import DkLaw.D.A20130160430

namespace DkLaw.C.B20250102705
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130160430", "11", 3⟩, ⟨"Indledning (hjemmel)", "A20130160430", "13", 0⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20130160430 § 11, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

end DkLaw.C.B20250102705

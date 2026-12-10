import DkLaw.Basic
import DkLaw.D.A20060156330

namespace DkLaw.C.B20130052305
open DkLaw

def extRefs_A20060156330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060156330", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20060156330", "9", 4⟩]
def expectedExtFaults_A20060156330_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20060156330 § 9, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20060156330_0 : checkExtParaRefsTo DkLaw.D.A20060156330.law extRefs_A20060156330_0 = expectedExtFaults_A20060156330_0 := by decide +kernel

end DkLaw.C.B20130052305

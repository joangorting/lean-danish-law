import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20150109305
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240104529", "4", 5⟩, ⟨"Indledning (hjemmel)", "A20240104529", "4", 6⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240104529 § 4, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20150109305

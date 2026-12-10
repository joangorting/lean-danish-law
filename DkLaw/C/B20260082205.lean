import DkLaw.Basic
import DkLaw.D.A20230039529

namespace DkLaw.C.B20260082205
open DkLaw

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230039529", "39 a", 0⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20230039529 § 39 a", "missing_para"⟩]
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

end DkLaw.C.B20260082205

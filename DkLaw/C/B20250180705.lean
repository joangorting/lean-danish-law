import DkLaw.Basic
import DkLaw.D.A20240116229

namespace DkLaw.C.B20250180705
open DkLaw

def extRefs_A20240116229_0 : List ExtParaRef := [⟨"§ 6", "A20240116229", "114", 1⟩, ⟨"Indledning (hjemmel)", "A20240116229", "107 a", 6⟩]
def expectedExtFaults_A20240116229_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240116229 § 107 a", "missing_para"⟩]
theorem ext_verified_A20240116229_0 : checkExtParaRefsTo DkLaw.D.A20240116229.law extRefs_A20240116229_0 = expectedExtFaults_A20240116229_0 := by decide +kernel

end DkLaw.C.B20250180705

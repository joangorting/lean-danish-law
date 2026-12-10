import DkLaw.Basic
import DkLaw.D.A20240116129

namespace DkLaw.C.B20250024805
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116129", "22 d", 2⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240116129 § 22 d", "missing_para"⟩]
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

end DkLaw.C.B20250024805

import DkLaw.Basic
import DkLaw.D.A20240116129

namespace DkLaw.C.B20250024705
open DkLaw

def extRefs_A20240116129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240116129", "21 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240116129", "30 a", 2⟩]
def expectedExtFaults_A20240116129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20240116129 § 21 a, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20240116129_0 : checkExtParaRefsTo DkLaw.D.A20240116129.law extRefs_A20240116129_0 = expectedExtFaults_A20240116129_0 := by decide +kernel

end DkLaw.C.B20250024705

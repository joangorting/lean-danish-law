import DkLaw.Basic
import DkLaw.D.A20250032129

namespace DkLaw.C.B20110110705
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 1", "A20250032129", "48", 1⟩, ⟨"Indledning (hjemmel)", "A20250032129", "48", 3⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250032129 § 48, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.B20110110705

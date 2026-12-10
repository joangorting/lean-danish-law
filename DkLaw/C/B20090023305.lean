import DkLaw.Basic
import DkLaw.D.A20250032129

namespace DkLaw.C.B20090023305
open DkLaw

def extRefs_A20250032129_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20250032129", "67", 2⟩, ⟨"Indledning (hjemmel)", "A20250032129", "61 a", 0⟩]
def expectedExtFaults_A20250032129_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250032129 § 61 a", "missing_para"⟩]
theorem ext_verified_A20250032129_0 : checkExtParaRefsTo DkLaw.D.A20250032129.law extRefs_A20250032129_0 = expectedExtFaults_A20250032129_0 := by decide +kernel

end DkLaw.C.B20090023305

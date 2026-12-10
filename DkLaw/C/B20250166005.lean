import DkLaw.Basic
import DkLaw.D.A20240100829

namespace DkLaw.C.B20250166005
open DkLaw

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1", "A20240100829", "70 g", 3⟩, ⟨"§ 1", "A20240100829", "70 g", 4⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := [⟨"§ 1", "A20240100829 § 70 g", "missing_para"⟩, ⟨"§ 1", "A20240100829 § 70 g", "missing_para"⟩]
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

end DkLaw.C.B20250166005

import DkLaw.Basic
import DkLaw.D.A20240028029

namespace DkLaw.C.B20260054705
open DkLaw

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1", "A20240028029", "203 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240028029", "203 a", 7⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := [⟨"§ 1", "A20240028029 § 203 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240028029 § 203 a", "missing_para"⟩]
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

end DkLaw.C.B20260054705

import DkLaw.Basic
import DkLaw.D.A20240001229

namespace DkLaw.C.B19910020805
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1", "A20240001229", "8 e", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 1", "A20240001229 § 8 e", "missing_para"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.B19910020805

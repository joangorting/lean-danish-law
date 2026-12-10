import DkLaw.Basic
import DkLaw.D.A20240001229

namespace DkLaw.C.A20120011830
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20240001229", "3 a", 8⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := [⟨"§ 6, stk. 3", "A20240001229 § 3 a", "missing_para"⟩]
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.A20120011830

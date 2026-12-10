import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20260073305
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 2", "A20260020729", "120", 1⟩, ⟨"§ 8, stk. 1", "A20260020729", "51 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260020729", "118 b", 4⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260020729 § 118 b", "missing_para"⟩]
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20260073305

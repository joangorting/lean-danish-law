import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20260073805
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 5", "A20260020729", "115", 10⟩, ⟨"§ 5", "A20260020729", "115", 7⟩, ⟨"§ 5", "A20260020729", "119 a", 3⟩, ⟨"§ 5", "A20260020729", "119 a", 4⟩, ⟨"§ 8, stk. 1", "A20260020729", "115", 10⟩, ⟨"Indledning (hjemmel)", "A20260020729", "119 a", 11⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20260073805

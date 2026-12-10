import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20220137405
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260020729", "115", 0⟩, ⟨"§ 4", "A20260020729", "115", 7⟩, ⟨"§ 4", "A20260020729", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "142 d", 4⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20220137405

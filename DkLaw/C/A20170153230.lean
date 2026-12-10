import DkLaw.Basic
import DkLaw.D.A20250118229

namespace DkLaw.C.A20170153230
open DkLaw

def extRefs_A20250118229_0 : List ExtParaRef := [⟨"§ 1", "A20250118229", "6", 0⟩, ⟨"§ 1", "A20250118229", "8", 0⟩]
def expectedExtFaults_A20250118229_0 : List ParaFault := []
theorem ext_verified_A20250118229_0 : checkExtParaRefsTo DkLaw.D.A20250118229.law extRefs_A20250118229_0 = expectedExtFaults_A20250118229_0 := by decide +kernel

end DkLaw.C.A20170153230

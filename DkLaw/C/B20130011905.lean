import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20130011905
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "115", 0⟩, ⟨"§ 1", "A20260020729", "91", 0⟩, ⟨"§ 1", "A20260020729", "92", 1⟩, ⟨"§ 1", "A20260020729", "92", 3⟩, ⟨"Indledning (hjemmel)", "A20260020729", "113", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20130011905

import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20210252405
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "91", 1⟩, ⟨"§ 1", "A20260020729", "91", 2⟩, ⟨"§ 1", "A20260020729", "92", 1⟩, ⟨"§ 1", "A20260020729", "92", 2⟩, ⟨"§ 1", "A20260020729", "92 b", 1⟩, ⟨"§ 1", "A20260020729", "92 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "103", 0⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20210252405

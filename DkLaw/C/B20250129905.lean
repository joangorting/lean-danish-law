import DkLaw.Basic
import DkLaw.D.A20250108929

namespace DkLaw.C.B20250129905
open DkLaw

def extRefs_A20250108929_0 : List ExtParaRef := [⟨"§ 1", "A20250108929", "55", 1⟩, ⟨"Indledning (hjemmel)", "A20250108929", "55", 2⟩, ⟨"Indledning (hjemmel)", "A20250108929", "62", 2⟩]
def expectedExtFaults_A20250108929_0 : List ParaFault := []
theorem ext_verified_A20250108929_0 : checkExtParaRefsTo DkLaw.D.A20250108929.law extRefs_A20250108929_0 = expectedExtFaults_A20250108929_0 := by decide +kernel

end DkLaw.C.B20250129905

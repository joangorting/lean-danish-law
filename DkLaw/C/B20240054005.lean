import DkLaw.Basic
import DkLaw.D.A20250037029

namespace DkLaw.C.B20240054005
open DkLaw

def extRefs_A20250037029_0 : List ExtParaRef := [⟨"§ 1", "A20250037029", "7 b", 0⟩, ⟨"§ 2, stk. 1", "A20250037029", "7 c", 3⟩, ⟨"Indledning (hjemmel)", "A20250037029", "7 c", 7⟩]
def expectedExtFaults_A20250037029_0 : List ParaFault := []
theorem ext_verified_A20250037029_0 : checkExtParaRefsTo DkLaw.D.A20250037029.law extRefs_A20250037029_0 = expectedExtFaults_A20250037029_0 := by decide +kernel

end DkLaw.C.B20240054005

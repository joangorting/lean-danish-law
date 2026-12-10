import DkLaw.Basic
import DkLaw.D.A20250146229

namespace DkLaw.C.B20260052905
open DkLaw

def extRefs_A20250146229_0 : List ExtParaRef := [⟨"§ 3", "A20250146229", "1 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250146229", "1 a", 3⟩]
def expectedExtFaults_A20250146229_0 : List ParaFault := []
theorem ext_verified_A20250146229_0 : checkExtParaRefsTo DkLaw.D.A20250146229.law extRefs_A20250146229_0 = expectedExtFaults_A20250146229_0 := by decide +kernel

end DkLaw.C.B20260052905

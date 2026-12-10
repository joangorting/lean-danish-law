import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240003105
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 3", "A20260080529", "101", 2⟩, ⟨"§ 16", "A20260080529", "101", 2⟩, ⟨"§ 18", "A20260080529", "101", 2⟩, ⟨"§ 19", "A20260080529", "101", 2⟩, ⟨"Indledning (hjemmel)", "A20260080529", "101", 3⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240003105

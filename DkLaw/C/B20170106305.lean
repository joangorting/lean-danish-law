import DkLaw.Basic
import DkLaw.D.A20250125429
import DkLaw.D.A20260020729

namespace DkLaw.C.B20170106305
open DkLaw

def extRefs_A20250125429_0 : List ExtParaRef := [⟨"§ 1", "A20250125429", "11 a", 1⟩, ⟨"§ 3", "A20250125429", "63", 1⟩]
def expectedExtFaults_A20250125429_0 : List ParaFault := []
theorem ext_verified_A20250125429_0 : checkExtParaRefsTo DkLaw.D.A20250125429.law extRefs_A20250125429_0 = expectedExtFaults_A20250125429_0 := by decide +kernel

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "92 a", 1⟩, ⟨"§ 1", "A20260020729", "115", 1⟩, ⟨"§ 1", "A20260020729", "115", 2⟩, ⟨"§ 1", "A20260020729", "115", 3⟩, ⟨"§ 1", "A20260020729", "115", 4⟩, ⟨"§ 1", "A20260020729", "115", 5⟩, ⟨"§ 1", "A20260020729", "117", 0⟩, ⟨"§ 3", "A20260020729", "129 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260020729", "102", 1⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20170106305

import DkLaw.Basic
import DkLaw.D.A20250113529
import DkLaw.D.A20260080529

namespace DkLaw.C.B20180149905
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250113529", "55", 5⟩, ⟨"Indledning (hjemmel)", "A20250113529", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 g", 8⟩, ⟨"Indledning (hjemmel)", "A20250113529", "105 h", 12⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260080529", "49", 5⟩, ⟨"Indledning (hjemmel)", "A20260080529", "63", 0⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20180149905

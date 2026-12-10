import DkLaw.Basic
import DkLaw.D.A20260080529

namespace DkLaw.C.B20240002805
open DkLaw

def extRefs_A20260080529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260080529", "14", 0⟩, ⟨"§ 4", "A20260080529", "69", 1⟩, ⟨"§ 9, stk. 2", "A20260080529", "73", 3⟩, ⟨"§ 9, stk. 2", "A20260080529", "73", 4⟩, ⟨"§ 11, stk. 2", "A20260080529", "73", 3⟩, ⟨"§ 11, stk. 2", "A20260080529", "73", 4⟩, ⟨"§ 13", "A20260080529", "69", 1⟩, ⟨"§ 19", "A20260080529", "69", 2⟩, ⟨"§ 27", "A20260080529", "69", 2⟩, ⟨"§ 28", "A20260080529", "69", 2⟩, ⟨"Indledning (hjemmel)", "A20260080529", "69", 4⟩]
def expectedExtFaults_A20260080529_0 : List ParaFault := []
theorem ext_verified_A20260080529_0 : checkExtParaRefsTo DkLaw.D.A20260080529.law extRefs_A20260080529_0 = expectedExtFaults_A20260080529_0 := by decide +kernel

end DkLaw.C.B20240002805

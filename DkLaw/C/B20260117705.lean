import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20260117705
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "72", 0⟩, ⟨"§ 6", "A20250129829", "68", 0⟩, ⟨"§ 6", "A20250129829", "69", 0⟩, ⟨"§ 6", "A20250129829", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20250129829", "72", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20260117705

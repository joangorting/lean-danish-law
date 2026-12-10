import DkLaw.Basic
import DkLaw.D.A20260028529

namespace DkLaw.C.B19270004003
open DkLaw

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 2", "A20260028529", "44", 0⟩, ⟨"§ 2", "A20260028529", "16", 0⟩, ⟨"§ 3", "A20260028529", "44", 0⟩, ⟨"§ 3", "A20260028529", "16", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B19270004003

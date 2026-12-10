import DkLaw.Basic
import DkLaw.D.A20260040229

namespace DkLaw.C.B20180076705
open DkLaw

def extRefs_A20260040229_0 : List ExtParaRef := [⟨"§ 1", "A20260040229", "38", 0⟩, ⟨"§ 1", "A20260040229", "36", 1⟩, ⟨"§ 1", "A20260040229", "37", 2⟩, ⟨"§ 1", "A20260040229", "41", 1⟩, ⟨"§ 1", "A20260040229", "43 a", 1⟩, ⟨"§ 3", "A20260040229", "36", 1⟩]
def expectedExtFaults_A20260040229_0 : List ParaFault := []
theorem ext_verified_A20260040229_0 : checkExtParaRefsTo DkLaw.D.A20260040229.law extRefs_A20260040229_0 = expectedExtFaults_A20260040229_0 := by decide +kernel

end DkLaw.C.B20180076705

import DkLaw.Basic
import DkLaw.D.A20240006229

namespace DkLaw.C.B20140099105
open DkLaw

def extRefs_A20240006229_0 : List ExtParaRef := [⟨"§ 1", "A20240006229", "36 c", 0⟩, ⟨"§ 2", "A20240006229", "36 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36 c", 1⟩, ⟨"Indledning (hjemmel)", "A20240006229", "36 c", 3⟩]
def expectedExtFaults_A20240006229_0 : List ParaFault := []
theorem ext_verified_A20240006229_0 : checkExtParaRefsTo DkLaw.D.A20240006229.law extRefs_A20240006229_0 = expectedExtFaults_A20240006229_0 := by decide +kernel

end DkLaw.C.B20140099105

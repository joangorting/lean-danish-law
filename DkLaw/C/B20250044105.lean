import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250044105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260043229", "125 h", 2⟩, ⟨"§ 3, stk. 1", "A20260043229", "125 h", 3⟩, ⟨"§ 4", "A20260043229", "125 h", 2⟩, ⟨"§ 4", "A20260043229", "125 h", 3⟩, ⟨"Indledning (hjemmel)", "A20260043229", "125 h", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250044105

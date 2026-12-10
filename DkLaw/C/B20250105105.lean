import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250105105
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260043229", "125 b", 7⟩, ⟨"§ 4, stk. 4", "A20260043229", "124", 0⟩, ⟨"§ 5", "A20260043229", "125 b", 4⟩, ⟨"§ 5", "A20260043229", "125 c", 1⟩, ⟨"§ 6, stk. 2", "A20260043229", "125 b", 7⟩, ⟨"§ 6, stk. 4", "A20260043229", "124", 0⟩, ⟨"§ 7", "A20260043229", "125 b", 4⟩, ⟨"§ 7", "A20260043229", "125 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "125 a", 8⟩, ⟨"Indledning (hjemmel)", "A20260043229", "125 b", 10⟩, ⟨"Indledning (hjemmel)", "A20260043229", "125 c", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250105105

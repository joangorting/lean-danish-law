import DkLaw.Basic
import DkLaw.D.A20260043229

namespace DkLaw.C.B20250170905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "307 b", 1⟩, ⟨"§ 3, stk. 1", "A20260043229", "307 b", 2⟩, ⟨"§ 4, stk. 1", "A20260043229", "125", 1⟩, ⟨"§ 8", "A20260043229", "125", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "125", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "307 b", 3⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20250170905

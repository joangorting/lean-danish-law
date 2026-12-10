import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20250086805
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044229", "72", 0⟩, ⟨"§ 6", "A20260044229", "72", 2⟩, ⟨"§ 6", "A20260044229", "72", 3⟩, ⟨"§ 6", "A20260044229", "72", 4⟩, ⟨"§ 6", "A20260044229", "72", 5⟩, ⟨"§ 6", "A20260044229", "72", 6⟩, ⟨"Indledning (hjemmel)", "A20260044229", "72", 10⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20250086805

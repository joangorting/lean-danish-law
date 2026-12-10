import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20250155305
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044229", "72", 0⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 1⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 2⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 3⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 4⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 5⟩, ⟨"§ 1, stk. 2", "A20260044229", "72", 6⟩, ⟨"§ 3", "A20260044229", "72", 0⟩, ⟨"§ 7, stk. 1", "A20260044229", "72", 2⟩, ⟨"§ 7, stk. 1", "A20260044229", "72", 3⟩, ⟨"§ 7, stk. 1", "A20260044229", "72", 4⟩, ⟨"§ 7, stk. 1", "A20260044229", "72", 5⟩, ⟨"§ 7, stk. 1", "A20260044229", "72", 6⟩, ⟨"Indledning (hjemmel)", "A20260044229", "72", 11⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20250155305

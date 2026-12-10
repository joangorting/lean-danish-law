import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20160047205
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20260044229", "81", 0⟩, ⟨"§ 27", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 5⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "73", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20160047205

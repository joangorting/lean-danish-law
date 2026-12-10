import DkLaw.Basic
import DkLaw.D.A20260044229

namespace DkLaw.C.B20210210705
open DkLaw

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260044229", "2", 2⟩, ⟨"§ 72", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "15 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "20 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "39", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := []
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20210210705

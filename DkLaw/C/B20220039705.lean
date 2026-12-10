import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20220039705
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "15 a", 0⟩, ⟨"§ 3, stk. 1", "A20260084229", "15 a", 3⟩, ⟨"§ 3, stk. 2", "A20260084229", "15 a", 2⟩, ⟨"§ 3, stk. 2", "A20260084229", "15 a", 3⟩, ⟨"§ 3, stk. 3", "A20260084229", "15 a", 3⟩, ⟨"§ 5, stk. 1", "A20260084229", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "15 a", 7⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20220039705

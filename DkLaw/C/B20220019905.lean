import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20220019905
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 15, stk. 2", "A20260084229", "41", 0⟩, ⟨"§ 15, stk. 2", "A20260084229", "42", 0⟩, ⟨"§ 15, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 15, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 17, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 17, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 17, stk. 3", "A20260084229", "42", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20220019905

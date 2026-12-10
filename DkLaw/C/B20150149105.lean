import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20150149105
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4", "A20260084229", "33", 1⟩, ⟨"§ 6, stk. 1", "A20260084229", "33", 1⟩, ⟨"§ 6, stk. 1", "A20260084229", "41", 1⟩, ⟨"§ 6, stk. 2", "A20260084229", "33", 1⟩, ⟨"§ 6, stk. 2", "A20260084229", "41", 1⟩, ⟨"§ 10, stk. 1", "A20260084229", "42", 1⟩, ⟨"§ 10, stk. 2", "A20260084229", "42", 1⟩, ⟨"§ 16, stk. 2", "A20260084229", "33", 1⟩, ⟨"§ 17, stk. 2", "A20260084229", "33", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "83", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20150149105

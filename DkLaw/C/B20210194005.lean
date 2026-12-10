import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20210194005
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 4, stk. 5", "A20260084229", "41", 0⟩, ⟨"§ 5, stk. 4", "A20260084229", "33", 0⟩, ⟨"§ 11", "A20260084229", "41", 0⟩, ⟨"§ 12, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 13, stk. 1", "A20260084229", "33", 0⟩, ⟨"§ 13, stk. 1", "A20260084229", "41", 0⟩, ⟨"§ 13, stk. 2", "A20260084229", "33", 0⟩, ⟨"§ 13, stk. 2", "A20260084229", "41", 0⟩, ⟨"§ 13, stk. 3", "A20260084229", "33", 0⟩, ⟨"§ 13, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 14, stk. 3", "A20260084229", "41", 0⟩, ⟨"§ 15", "A20260084229", "33", 0⟩, ⟨"§ 26", "A20260084229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "13", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "35 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "41 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20210194005

import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260081005
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 12, stk. 3", "A20260084229", "1", 0⟩, ⟨"§ 12, stk. 3", "A20260084229", "3", 0⟩, ⟨"§ 13, stk. 4", "A20260084229", "46 c", 0⟩, ⟨"§ 15, stk. 1", "A20260084229", "6 b", 0⟩, ⟨"§ 58, stk. 3", "A20260084229", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "44", 8⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "45 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "46 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "47", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "79 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260081005

import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20170084405
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 1", "A20260084229", "42", 0⟩, ⟨"§ 3, stk. 3", "A20260084229", "101", 0⟩, ⟨"§ 20, stk. 3", "A20260084229", "18", 2⟩, ⟨"§ 20, stk. 5", "A20260084229", "42", 1⟩, ⟨"§ 20, stk. 5", "A20260084229", "42", 2⟩, ⟨"§ 20, stk. 5", "A20260084229", "42", 3⟩, ⟨"§ 20, stk. 5", "A20260084229", "42", 4⟩, ⟨"§ 23", "A20260084229", "93", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "7 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "18", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "92", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20170084405

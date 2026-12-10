import DkLaw.Basic
import DkLaw.D.A20260084229

namespace DkLaw.C.B20260085305
open DkLaw

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20260084229", "111 a", 1⟩, ⟨"§ 18, stk. 1", "A20260084229", "111 a", 2⟩, ⟨"§ 18, stk. 1", "A20260084229", "111 a", 3⟩, ⟨"§ 35, stk. 1", "A20260084229", "111 a", 3⟩, ⟨"§ 39, stk. 4", "A20260084229", "111 a", 3⟩, ⟨"§ 77, stk. 1", "A20260084229", "9 c", 1⟩, ⟨"§ 81, stk. 2", "A20260084229", "111 a", 0⟩, ⟨"§ 85, stk. 4", "A20260084229", "111 a", 4⟩, ⟨"§ 99, stk. 1", "A20260084229", "9 e", 1⟩, ⟨"§ 100, stk. 1", "A20260084229", "9 e", 2⟩, ⟨"§ 101, stk. 6", "A20260084229", "92", 3⟩, ⟨"§ 105, stk. 2", "A20260084229", "110 a", 1⟩, ⟨"§ 105, stk. 2", "A20260084229", "111 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9 e", 4⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9 f", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "9 p", 9⟩, ⟨"Indledning (hjemmel)", "A20260084229", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "53", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "53 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "55 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "56", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "67", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 1⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 2⟩, ⟨"Indledning (hjemmel)", "A20260084229", "88", 3⟩, ⟨"Indledning (hjemmel)", "A20260084229", "89 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260084229", "110", 3⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := [⟨"§ 101, stk. 6", "A20260084229 § 92, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20260085305

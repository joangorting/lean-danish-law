import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20260113405
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20240092729", "73 a", 1⟩, ⟨"§ 10", "A20240092729", "90", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "71", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "72", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 8⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "90", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := [⟨"§ 4, stk. 1", "A20240092729 § 73 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240092729 § 73 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240092729 § 73 a", "missing_para"⟩, ⟨"Indledning (hjemmel)", "A20240092729 § 78, stk. 8", "stk_out_of_range"⟩]
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20260113405

import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20180106105
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "8", 1⟩, ⟨"§ 1, stk. 1", "A20240092729", "8", 2⟩, ⟨"§ 2", "A20240092729", "8", 1⟩, ⟨"§ 6, stk. 1", "A20240092729", "65 b", 1⟩, ⟨"§ 6, stk. 3", "A20240092729", "87", 3⟩, ⟨"§ 7, stk. 1", "A20240092729", "65 b", 1⟩, ⟨"§ 8", "A20240092729", "89", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240092729", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20240092729", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 9⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20180106105

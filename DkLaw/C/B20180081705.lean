import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20180081705
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 1, stk. 2", "A20240092729", "21", 2⟩, ⟨"§ 9, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 13, stk. 2", "A20240092729", "21", 3⟩, ⟨"§ 14, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 15, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 16, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 17, stk. 1", "A20240092729", "21", 2⟩, ⟨"§ 20, stk. 1", "A20240092729", "73", 1⟩, ⟨"§ 20, stk. 2", "A20240092729", "21", 1⟩, ⟨"§ 21, stk. 3", "A20240092729", "87", 7⟩, ⟨"§ 21, stk. 4", "A20240092729", "87", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "21", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "67", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 9⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20180081705

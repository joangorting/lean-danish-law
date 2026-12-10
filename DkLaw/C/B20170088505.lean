import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20170088505
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20240092729", "3", 0⟩, ⟨"§ 24, stk. 1", "A20240092729", "89", 0⟩, ⟨"§ 24, stk. 2", "A20240092729", "1", 0⟩, ⟨"§ 24, stk. 2", "A20240092729", "2", 0⟩, ⟨"§ 24, stk. 4", "A20240092729", "1", 0⟩, ⟨"§ 24, stk. 4", "A20240092729", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 0⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20170088505

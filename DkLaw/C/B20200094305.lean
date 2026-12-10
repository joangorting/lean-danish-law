import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20200094305
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 19, stk. 2", "A20240092729", "1", 0⟩, ⟨"§ 19, stk. 2", "A20240092729", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "55", 5⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20200094305

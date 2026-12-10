import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20160093805
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 13, stk. 2", "A20240092729", "1", 1⟩, ⟨"§ 13, stk. 2", "A20240092729", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20240092729", "51", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "70", 0⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "78", 6⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20160093805

import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20190080905
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 5", "A20240092729", "29", 3⟩, ⟨"§ 15, stk. 2", "A20240092729", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "29", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "29", 5⟩, ⟨"Indledning (hjemmel)", "A20240092729", "89", 3⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20190080905

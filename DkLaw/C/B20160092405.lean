import DkLaw.Basic
import DkLaw.D.A20240092729

namespace DkLaw.C.B20160092405
open DkLaw

def extRefs_A20240092729_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20240092729", "51", 1⟩, ⟨"§ 4", "A20240092729", "73", 1⟩, ⟨"§ 4", "A20240092729", "51", 1⟩, ⟨"§ 5, stk. 3", "A20240092729", "87", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "52", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "68", 1⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 3⟩, ⟨"Indledning (hjemmel)", "A20240092729", "73", 7⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 9⟩, ⟨"Indledning (hjemmel)", "A20240092729", "87", 10⟩]
def expectedExtFaults_A20240092729_0 : List ParaFault := []
theorem ext_verified_A20240092729_0 : checkExtParaRefsTo DkLaw.D.A20240092729.law extRefs_A20240092729_0 = expectedExtFaults_A20240092729_0 := by decide +kernel

end DkLaw.C.B20160092405

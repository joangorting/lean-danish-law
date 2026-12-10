import DkLaw.Basic
import DkLaw.D.A20240001229

namespace DkLaw.C.B20180130405
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240001229", "51", 0⟩, ⟨"§ 1, stk. 3", "A20240001229", "51", 0⟩, ⟨"§ 4, stk. 5", "A20240001229", "49", 1⟩, ⟨"Indledning (hjemmel)", "A20240001229", "52", 0⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.B20180130405

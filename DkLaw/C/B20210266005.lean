import DkLaw.Basic
import DkLaw.D.A20240001229

namespace DkLaw.C.B20210266005
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 1", "A20240001229", "67 a", 1⟩, ⟨"§ 1", "A20240001229", "67 a", 2⟩, ⟨"§ 4", "A20240001229", "67 a", 1⟩, ⟨"§ 4", "A20240001229", "67 a", 2⟩, ⟨"§ 8, stk. 1", "A20240001229", "67 a", 1⟩, ⟨"§ 8, stk. 1", "A20240001229", "67 a", 2⟩, ⟨"§ 9, stk. 1", "A20240001229", "67 a", 1⟩, ⟨"§ 9, stk. 1", "A20240001229", "67 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240001229", "67 a", 3⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.B20210266005

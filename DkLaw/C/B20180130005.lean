import DkLaw.Basic
import DkLaw.D.A20240001229

namespace DkLaw.C.B20180130005
open DkLaw

def extRefs_A20240001229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240001229", "8", 1⟩, ⟨"§ 2, stk. 1", "A20240001229", "8", 2⟩, ⟨"§ 2, stk. 2", "A20240001229", "8", 1⟩, ⟨"Indledning (hjemmel)", "A20240001229", "15", 1⟩]
def expectedExtFaults_A20240001229_0 : List ParaFault := []
theorem ext_verified_A20240001229_0 : checkExtParaRefsTo DkLaw.D.A20240001229.law extRefs_A20240001229_0 = expectedExtFaults_A20240001229_0 := by decide +kernel

end DkLaw.C.B20180130005

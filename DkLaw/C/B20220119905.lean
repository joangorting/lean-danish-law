import DkLaw.Basic
import DkLaw.D.A20230151029

namespace DkLaw.C.B20220119905
open DkLaw

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 1", "A20230151029", "44", 0⟩, ⟨"§ 1", "A20230151029", "47", 0⟩, ⟨"§ 2", "A20230151029", "45", 1⟩, ⟨"Indledning (hjemmel)", "A20230151029", "48", 1⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := []
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

end DkLaw.C.B20220119905

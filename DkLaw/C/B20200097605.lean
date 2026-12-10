import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20200097605
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1", "A20200135029", "38 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "38 b", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20200097605

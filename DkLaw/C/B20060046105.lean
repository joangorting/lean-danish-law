import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20060046105
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200135029", "3", 1⟩, ⟨"§ 2, stk. 2", "A20200135029", "45", 1⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20060046105

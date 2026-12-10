import DkLaw.Basic
import DkLaw.D.A20230042429

namespace DkLaw.C.B20000051305
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230042429", "17 c", 2⟩, ⟨"§ 2, stk. 1", "A20230042429", "17 c", 3⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B20000051305

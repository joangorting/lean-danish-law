import DkLaw.Basic
import DkLaw.D.A20230042429

namespace DkLaw.C.B19960113205
open DkLaw

def extRefs_A20230042429_0 : List ExtParaRef := [⟨"§ 19, stk. 3", "A20230042429", "17", 2⟩]
def expectedExtFaults_A20230042429_0 : List ParaFault := []
theorem ext_verified_A20230042429_0 : checkExtParaRefsTo DkLaw.D.A20230042429.law extRefs_A20230042429_0 = expectedExtFaults_A20230042429_0 := by decide +kernel

end DkLaw.C.B19960113205

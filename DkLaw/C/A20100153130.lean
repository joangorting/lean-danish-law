import DkLaw.Basic
import DkLaw.D.A20040143930

namespace DkLaw.C.A20100153130
open DkLaw

def extRefs_A20040143930_0 : List ExtParaRef := [⟨"§ 25", "A20040143930", "23", 0⟩]
def expectedExtFaults_A20040143930_0 : List ParaFault := []
theorem ext_verified_A20040143930_0 : checkExtParaRefsTo DkLaw.D.A20040143930.law extRefs_A20040143930_0 = expectedExtFaults_A20040143930_0 := by decide +kernel

end DkLaw.C.A20100153130

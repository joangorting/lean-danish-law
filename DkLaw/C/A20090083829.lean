import DkLaw.Basic
import DkLaw.D.A20210171129

namespace DkLaw.C.A20090083829
open DkLaw

def extRefs_A20210171129_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20210171129", "12", 0⟩, ⟨"§ 11", "A20210171129", "10", 0⟩]
def expectedExtFaults_A20210171129_0 : List ParaFault := []
theorem ext_verified_A20210171129_0 : checkExtParaRefsTo DkLaw.D.A20210171129.law extRefs_A20210171129_0 = expectedExtFaults_A20210171129_0 := by decide +kernel

end DkLaw.C.A20090083829

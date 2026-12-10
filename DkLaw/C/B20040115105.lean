import DkLaw.Basic
import DkLaw.D.A20200128129

namespace DkLaw.C.B20040115105
open DkLaw

def extRefs_A20200128129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200128129", "6 a", 2⟩]
def expectedExtFaults_A20200128129_0 : List ParaFault := []
theorem ext_verified_A20200128129_0 : checkExtParaRefsTo DkLaw.D.A20200128129.law extRefs_A20200128129_0 = expectedExtFaults_A20200128129_0 := by decide +kernel

end DkLaw.C.B20040115105

import DkLaw.Basic
import DkLaw.D.A19920022830

namespace DkLaw.C.A19970038730
open DkLaw

def extRefs_A19920022830_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A19920022830", "1", 0⟩]
def expectedExtFaults_A19920022830_0 : List ParaFault := []
theorem ext_verified_A19920022830_0 : checkExtParaRefsTo DkLaw.D.A19920022830.law extRefs_A19920022830_0 = expectedExtFaults_A19920022830_0 := by decide +kernel

end DkLaw.C.A19970038730

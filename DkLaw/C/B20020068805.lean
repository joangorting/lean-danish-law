import DkLaw.Basic
import DkLaw.D.A20200135329

namespace DkLaw.C.B20020068805
open DkLaw

def extRefs_A20200135329_0 : List ExtParaRef := [⟨"§ 8, stk. 3", "A20200135329", "14", 0⟩]
def expectedExtFaults_A20200135329_0 : List ParaFault := []
theorem ext_verified_A20200135329_0 : checkExtParaRefsTo DkLaw.D.A20200135329.law extRefs_A20200135329_0 = expectedExtFaults_A20200135329_0 := by decide +kernel

end DkLaw.C.B20020068805

import DkLaw.Basic
import DkLaw.D.A20210050029

namespace DkLaw.C.A20200039029
open DkLaw

def extRefs_A20210050029_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "A20210050029", "10", 2⟩, ⟨"§ 3, stk. 3", "A20210050029", "10", 3⟩]
def expectedExtFaults_A20210050029_0 : List ParaFault := []
theorem ext_verified_A20210050029_0 : checkExtParaRefsTo DkLaw.D.A20210050029.law extRefs_A20210050029_0 = expectedExtFaults_A20210050029_0 := by decide +kernel

end DkLaw.C.A20200039029

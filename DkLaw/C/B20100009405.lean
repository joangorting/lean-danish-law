import DkLaw.Basic
import DkLaw.D.B20100009505

namespace DkLaw.C.B20100009405
open DkLaw

def extRefs_B20100009505_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "B20100009505", "12", 1⟩, ⟨"§ 14, stk. 1", "B20100009505", "12", 2⟩]
def expectedExtFaults_B20100009505_0 : List ParaFault := []
theorem ext_verified_B20100009505_0 : checkExtParaRefsTo DkLaw.D.B20100009505.law extRefs_B20100009505_0 = expectedExtFaults_B20100009505_0 := by decide +kernel

end DkLaw.C.B20100009405

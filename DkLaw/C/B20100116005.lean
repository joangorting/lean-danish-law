import DkLaw.Basic
import DkLaw.D.A20190081729

namespace DkLaw.C.B20100116005
open DkLaw

def extRefs_A20190081729_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20190081729", "7 a", 0⟩, ⟨"Indledning (hjemmel)", "A20190081729", "7 a", 10⟩]
def expectedExtFaults_A20190081729_0 : List ParaFault := []
theorem ext_verified_A20190081729_0 : checkExtParaRefsTo DkLaw.D.A20190081729.law extRefs_A20190081729_0 = expectedExtFaults_A20190081729_0 := by decide +kernel

end DkLaw.C.B20100116005

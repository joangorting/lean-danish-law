import DkLaw.Basic
import DkLaw.D.A20190155330

namespace DkLaw.C.A20200096630
open DkLaw

def extRefs_A20190155330_0 : List ExtParaRef := [⟨"§ 4", "A20190155330", "3", 1⟩]
def expectedExtFaults_A20190155330_0 : List ParaFault := []
theorem ext_verified_A20190155330_0 : checkExtParaRefsTo DkLaw.D.A20190155330.law extRefs_A20190155330_0 = expectedExtFaults_A20190155330_0 := by decide +kernel

end DkLaw.C.A20200096630

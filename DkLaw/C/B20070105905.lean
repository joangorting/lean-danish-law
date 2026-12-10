import DkLaw.Basic
import DkLaw.D.A20260079329

namespace DkLaw.C.B20070105905
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 1", "A20260079329", "3", 4⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

end DkLaw.C.B20070105905

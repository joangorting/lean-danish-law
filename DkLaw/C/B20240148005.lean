import DkLaw.Basic
import DkLaw.D.B20240147705

namespace DkLaw.C.B20240148005
open DkLaw

def extRefs_B20240147705_0 : List ExtParaRef := [⟨"§ 13", "B20240147705", "3", 1⟩]
def expectedExtFaults_B20240147705_0 : List ParaFault := []
theorem ext_verified_B20240147705_0 : checkExtParaRefsTo DkLaw.D.B20240147705.law extRefs_B20240147705_0 = expectedExtFaults_B20240147705_0 := by decide +kernel

end DkLaw.C.B20240148005

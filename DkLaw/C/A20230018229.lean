import DkLaw.Basic
import DkLaw.D.A20240028929

namespace DkLaw.C.A20230018229
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 3 b", "A20240028929", "22", 0⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

end DkLaw.C.A20230018229

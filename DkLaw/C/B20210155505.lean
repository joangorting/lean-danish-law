import DkLaw.Basic
import DkLaw.D.A20240020929

namespace DkLaw.C.B20210155505
open DkLaw

def extRefs_A20240020929_0 : List ExtParaRef := [⟨"§ 2", "A20240020929", "13", 1⟩]
def expectedExtFaults_A20240020929_0 : List ParaFault := []
theorem ext_verified_A20240020929_0 : checkExtParaRefsTo DkLaw.D.A20240020929.law extRefs_A20240020929_0 = expectedExtFaults_A20240020929_0 := by decide +kernel

end DkLaw.C.B20210155505

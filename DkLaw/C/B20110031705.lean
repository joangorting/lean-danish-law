import DkLaw.Basic
import DkLaw.D.A20250126929

namespace DkLaw.C.B20110031705
open DkLaw

def extRefs_A20250126929_0 : List ExtParaRef := [⟨"§ 1", "A20250126929", "7 a", 1⟩]
def expectedExtFaults_A20250126929_0 : List ParaFault := []
theorem ext_verified_A20250126929_0 : checkExtParaRefsTo DkLaw.D.A20250126929.law extRefs_A20250126929_0 = expectedExtFaults_A20250126929_0 := by decide +kernel

end DkLaw.C.B20110031705

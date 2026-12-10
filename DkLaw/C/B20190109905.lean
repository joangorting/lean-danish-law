import DkLaw.Basic
import DkLaw.D.A20250031929

namespace DkLaw.C.B20190109905
open DkLaw

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"§ 23", "A20250031929", "31", 2⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

end DkLaw.C.B20190109905

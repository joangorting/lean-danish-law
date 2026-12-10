import DkLaw.Basic
import DkLaw.D.A20240141929

namespace DkLaw.C.B20200113705
open DkLaw

def extRefs_A20240141929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240141929", "23", 5⟩, ⟨"Indledning (hjemmel)", "A20240141929", "23", 6⟩]
def expectedExtFaults_A20240141929_0 : List ParaFault := []
theorem ext_verified_A20240141929_0 : checkExtParaRefsTo DkLaw.D.A20240141929.law extRefs_A20240141929_0 = expectedExtFaults_A20240141929_0 := by decide +kernel

end DkLaw.C.B20200113705

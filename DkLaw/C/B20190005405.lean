import DkLaw.Basic
import DkLaw.D.A20240141929

namespace DkLaw.C.B20190005405
open DkLaw

def extRefs_A20240141929_0 : List ExtParaRef := [⟨"§ 1", "A20240141929", "8", 3⟩, ⟨"§ 1", "A20240141929", "9 a", 1⟩, ⟨"§ 1", "A20240141929", "9 a", 2⟩, ⟨"§ 1", "A20240141929", "12", 1⟩, ⟨"§ 1", "A20240141929", "23", 1⟩, ⟨"Indledning (hjemmel)", "A20240141929", "23", 5⟩]
def expectedExtFaults_A20240141929_0 : List ParaFault := []
theorem ext_verified_A20240141929_0 : checkExtParaRefsTo DkLaw.D.A20240141929.law extRefs_A20240141929_0 = expectedExtFaults_A20240141929_0 := by decide +kernel

end DkLaw.C.B20190005405

import DkLaw.Basic
import DkLaw.D.A20250031929

namespace DkLaw.C.B20120070005
open DkLaw

def extRefs_A20250031929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250031929", "16 b", 4⟩]
def expectedExtFaults_A20250031929_0 : List ParaFault := []
theorem ext_verified_A20250031929_0 : checkExtParaRefsTo DkLaw.D.A20250031929.law extRefs_A20250031929_0 = expectedExtFaults_A20250031929_0 := by decide +kernel

end DkLaw.C.B20120070005

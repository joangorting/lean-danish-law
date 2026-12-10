import DkLaw.Basic
import DkLaw.D.A20240005329

namespace DkLaw.C.B20250060105
open DkLaw

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240005329", "29", 0⟩, ⟨"Indledning (hjemmel)", "A20240005329", "47 a", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

end DkLaw.C.B20250060105

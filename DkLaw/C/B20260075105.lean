import DkLaw.Basic
import DkLaw.D.A20240105129

namespace DkLaw.C.B20260075105
open DkLaw

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105129", "1", 3⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

end DkLaw.C.B20260075105

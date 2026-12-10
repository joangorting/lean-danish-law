import DkLaw.Basic
import DkLaw.D.A20240105129

namespace DkLaw.C.B20170162805
open DkLaw

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240105129", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20240105129", "35", 3⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

end DkLaw.C.B20170162805

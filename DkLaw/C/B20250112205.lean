import DkLaw.Basic
import DkLaw.D.A20240039129

namespace DkLaw.C.B20250112205
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240039129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20240039129", "18 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240039129", "34", 1⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := []
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

end DkLaw.C.B20250112205

import DkLaw.Basic
import DkLaw.D.A20240103129

namespace DkLaw.C.B20240071605
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240103129", "14 a", 4⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

end DkLaw.C.B20240071605

import DkLaw.Basic
import DkLaw.D.A20250053729

namespace DkLaw.C.B20220154505
open DkLaw

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250053729", "4", 1⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

end DkLaw.C.B20220154505

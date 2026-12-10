import DkLaw.Basic
import DkLaw.D.A20250053729

namespace DkLaw.C.B20200095105
open DkLaw

def extRefs_A20250053729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250053729", "6 b", 8⟩, ⟨"Indledning (hjemmel)", "A20250053729", "6 b", 9⟩, ⟨"Indledning (hjemmel)", "A20250053729", "31", 2⟩]
def expectedExtFaults_A20250053729_0 : List ParaFault := []
theorem ext_verified_A20250053729_0 : checkExtParaRefsTo DkLaw.D.A20250053729.law extRefs_A20250053729_0 = expectedExtFaults_A20250053729_0 := by decide +kernel

end DkLaw.C.B20200095105

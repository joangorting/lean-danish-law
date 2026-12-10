import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20190124205
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1", "A20260066729", "38", 0⟩, ⟨"§ 4", "A20260066729", "55", 0⟩, ⟨"§ 5", "A20260066729", "38", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "38", 5⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20190124205

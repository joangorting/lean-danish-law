import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20230137405
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1", "A20260066729", "48", 5⟩, ⟨"§ 1", "A20260066729", "88", 0⟩, ⟨"§ 2", "A20260066729", "48", 6⟩, ⟨"§ 2", "A20260066729", "52", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "44", 9⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20230137405

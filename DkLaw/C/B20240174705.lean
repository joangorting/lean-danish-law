import DkLaw.Basic
import DkLaw.D.A20250101729

namespace DkLaw.C.B20240174705
open DkLaw

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1", "A20250101729", "13 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "13 b", 1⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20240174705

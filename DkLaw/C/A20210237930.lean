import DkLaw.Basic
import DkLaw.D.A20250101729

namespace DkLaw.C.A20210237930
open DkLaw

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 13", "A20250101729", "28 a", 4⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.A20210237930

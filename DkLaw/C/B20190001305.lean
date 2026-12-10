import DkLaw.Basic
import DkLaw.D.A20260042729

namespace DkLaw.C.B20190001305
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1", "A20260042729", "12", 0⟩, ⟨"§ 9", "A20260042729", "9", 0⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20190001305

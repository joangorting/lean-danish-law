import DkLaw.Basic
import DkLaw.D.A20260042729

namespace DkLaw.C.B20200067605
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 1", "A20260042729", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20260042729", "2", 7⟩, ⟨"Indledning (hjemmel)", "A20260042729", "35", 5⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 9⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20200067605

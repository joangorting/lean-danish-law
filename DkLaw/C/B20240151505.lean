import DkLaw.Basic
import DkLaw.D.A20260042729

namespace DkLaw.C.B20240151505
open DkLaw

def extRefs_A20260042729_0 : List ExtParaRef := [⟨"§ 2", "A20260042729", "49", 0⟩, ⟨"§ 3", "A20260042729", "49", 1⟩, ⟨"§ 4, stk. 2", "A20260042729", "50", 0⟩, ⟨"§ 5, stk. 2", "A20260042729", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20260042729", "49", 5⟩, ⟨"Indledning (hjemmel)", "A20260042729", "117", 9⟩]
def expectedExtFaults_A20260042729_0 : List ParaFault := []
theorem ext_verified_A20260042729_0 : checkExtParaRefsTo DkLaw.D.A20260042729.law extRefs_A20260042729_0 = expectedExtFaults_A20260042729_0 := by decide +kernel

end DkLaw.C.B20240151505

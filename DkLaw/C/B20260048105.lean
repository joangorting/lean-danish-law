import DkLaw.Basic
import DkLaw.D.A20260046529

namespace DkLaw.C.B20260048105
open DkLaw

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 10, stk. 1", "A20260046529", "24 a", 2⟩, ⟨"§ 10, stk. 1", "A20260046529", "24 a", 3⟩, ⟨"§ 14, stk. 2", "A20260046529", "24 a", 2⟩, ⟨"§ 14, stk. 2", "A20260046529", "24 a", 3⟩, ⟨"Indledning (hjemmel)", "A20260046529", "25 a", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "25 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20260048105

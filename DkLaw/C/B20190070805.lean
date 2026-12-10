import DkLaw.Basic
import DkLaw.D.A20250129429

namespace DkLaw.C.B20190070805
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129429", "114 j", 3⟩, ⟨"Indledning (hjemmel)", "A20250129429", "114 j", 3⟩, ⟨"Indledning (hjemmel)", "A20250129429", "114 j", 4⟩, ⟨"Indledning (hjemmel)", "A20250129429", "114 j", 5⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.B20190070805

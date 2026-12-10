import DkLaw.Basic
import DkLaw.D.A20250125329

namespace DkLaw.C.B20160139105
open DkLaw

def extRefs_A20250125329_0 : List ExtParaRef := [⟨"§ 1", "A20250125329", "24 f", 1⟩, ⟨"§ 3", "A20250125329", "2", 1⟩, ⟨"§ 3", "A20250125329", "2", 2⟩, ⟨"§ 3", "A20250125329", "24 f", 1⟩, ⟨"§ 5, stk. 1", "A20250125329", "24 f", 1⟩, ⟨"Indledning (hjemmel)", "A20250125329", "29", 4⟩, ⟨"Indledning (hjemmel)", "A20250125329", "32", 3⟩]
def expectedExtFaults_A20250125329_0 : List ParaFault := []
theorem ext_verified_A20250125329_0 : checkExtParaRefsTo DkLaw.D.A20250125329.law extRefs_A20250125329_0 = expectedExtFaults_A20250125329_0 := by decide +kernel

end DkLaw.C.B20160139105

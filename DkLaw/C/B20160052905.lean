import DkLaw.Basic
import DkLaw.D.A20250035229

namespace DkLaw.C.B20160052905
open DkLaw

def extRefs_A20250035229_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250035229", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20250035229", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20250035229", "15", 3⟩, ⟨"Indledning (hjemmel)", "A20250035229", "20", 0⟩]
def expectedExtFaults_A20250035229_0 : List ParaFault := []
theorem ext_verified_A20250035229_0 : checkExtParaRefsTo DkLaw.D.A20250035229.law extRefs_A20250035229_0 = expectedExtFaults_A20250035229_0 := by decide +kernel

end DkLaw.C.B20160052905

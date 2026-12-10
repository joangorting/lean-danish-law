import DkLaw.Basic
import DkLaw.D.A20250003229

namespace DkLaw.C.B20250026805
open DkLaw

def extRefs_A20250003229_0 : List ExtParaRef := [⟨"§ 8, stk. 7", "A20250003229", "52", 1⟩, ⟨"Indledning (hjemmel)", "A20250003229", "8", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "49", 0⟩, ⟨"Indledning (hjemmel)", "A20250003229", "60", 3⟩]
def expectedExtFaults_A20250003229_0 : List ParaFault := []
theorem ext_verified_A20250003229_0 : checkExtParaRefsTo DkLaw.D.A20250003229.law extRefs_A20250003229_0 = expectedExtFaults_A20250003229_0 := by decide +kernel

end DkLaw.C.B20250026805

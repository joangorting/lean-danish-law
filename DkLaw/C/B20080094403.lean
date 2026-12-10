import DkLaw.Basic
import DkLaw.D.A20250015829

namespace DkLaw.C.B20080094403
open DkLaw

def extRefs_A20250015829_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20250015829", "7", 0⟩, ⟨"§ 4, stk. 1", "A20250015829", "1", 3⟩, ⟨"§ 4, stk. 1", "A20250015829", "1", 4⟩, ⟨"§ 7, stk. 4", "A20250015829", "2", 1⟩, ⟨"§ 7, stk. 6", "A20250015829", "2", 1⟩, ⟨"§ 13", "A20250015829", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20250015829", "3", 0⟩]
def expectedExtFaults_A20250015829_0 : List ParaFault := []
theorem ext_verified_A20250015829_0 : checkExtParaRefsTo DkLaw.D.A20250015829.law extRefs_A20250015829_0 = expectedExtFaults_A20250015829_0 := by decide +kernel

end DkLaw.C.B20080094403

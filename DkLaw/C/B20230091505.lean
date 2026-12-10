import DkLaw.Basic
import DkLaw.D.A20250001729

namespace DkLaw.C.B20230091505
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 9, stk. 1", "A20250001729", "6 d", 0⟩, ⟨"§ 10, stk. 3", "A20250001729", "2", 0⟩, ⟨"§ 10, stk. 3", "A20250001729", "3", 0⟩, ⟨"§ 10, stk. 4", "A20250001729", "2 a", 1⟩, ⟨"§ 10, stk. 4", "A20250001729", "2 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250001729", "4", 7⟩, ⟨"Indledning (hjemmel)", "A20250001729", "7 a", 4⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

end DkLaw.C.B20230091505

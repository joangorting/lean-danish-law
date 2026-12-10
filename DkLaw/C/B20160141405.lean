import DkLaw.Basic
import DkLaw.D.A20250001729

namespace DkLaw.C.B20160141405
open DkLaw

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20250001729", "4 a", 4⟩, ⟨"§ 4, stk. 4", "A20250001729", "4 a", 5⟩, ⟨"§ 4, stk. 5", "A20250001729", "6", 0⟩, ⟨"§ 7, stk. 4", "A20250001729", "4 a", 0⟩, ⟨"§ 7, stk. 4", "A20250001729", "6", 0⟩, ⟨"§ 7, stk. 5", "A20250001729", "6", 0⟩, ⟨"§ 8, stk. 2", "A20250001729", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20250001729", "10 b", 6⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

end DkLaw.C.B20160141405

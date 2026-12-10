import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20070147505
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "260", 2⟩, ⟨"§ 1, stk. 1", "A20250129829", "260", 3⟩, ⟨"§ 1, stk. 1", "A20250129829", "260", 6⟩, ⟨"§ 1, stk. 1", "A20250129829", "260", 8⟩, ⟨"§ 1, stk. 1", "A20250129829", "260", 9⟩, ⟨"§ 1, stk. 1", "A20250129829", "136", 8⟩, ⟨"§ 15", "A20250129829", "267 c", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "267 a", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20070147505

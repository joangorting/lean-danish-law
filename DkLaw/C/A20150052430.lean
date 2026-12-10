import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20150052430
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 36, stk. 3", "A20250129829", "331", 0⟩, ⟨"§ 36, stk. 3", "A20250129829", "335", 0⟩, ⟨"§ 36, stk. 3", "A20250129829", "325", 0⟩, ⟨"§ 37, stk. 2", "A20250129829", "331", 0⟩, ⟨"§ 37, stk. 2", "A20250129829", "332", 0⟩, ⟨"§ 37, stk. 2", "A20250129829", "334", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20150052430

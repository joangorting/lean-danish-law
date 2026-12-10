import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A20230040630
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 11, stk. 1", "A20250129829", "348", 0⟩, ⟨"§ 14, stk. 2", "A20250129829", "413", 0⟩, ⟨"§ 14, stk. 2", "A20250129829", "429", 0⟩, ⟨"§ 16, stk. 7", "A20250129829", "327", 0⟩, ⟨"§ 16, stk. 7", "A20250129829", "328", 0⟩, ⟨"§ 16, stk. 7", "A20250129829", "329", 0⟩, ⟨"§ 16, stk. 7", "A20250129829", "325", 0⟩, ⟨"§ 22, stk. 2", "A20250129829", "368", 1⟩, ⟨"§ 23, stk. 3", "A20250129829", "298", 1⟩, ⟨"§ 23, stk. 3", "A20250129829", "298", 2⟩, ⟨"§ 23, stk. 3", "A20250129829", "344", 2⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A20230040630

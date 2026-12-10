import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.A19750018230
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250129829", "1", 1⟩, ⟨"§ 4, stk. 1", "A20250129829", "299", 0⟩, ⟨"§ 4, stk. 2", "A20250129829", "745", 0⟩, ⟨"§ 4, stk. 3", "A20250129829", "178", 1⟩, ⟨"§ 5, stk. 1", "A20250129829", "169", 0⟩, ⟨"§ 5, stk. 1", "A20250129829", "172", 0⟩, ⟨"§ 6", "A20250129829", "178", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20250129829 § 745", "repealed_para"⟩]
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.A19750018230

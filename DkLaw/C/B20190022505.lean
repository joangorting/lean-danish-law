import DkLaw.Basic
import DkLaw.D.A20250129829

namespace DkLaw.C.B20190022505
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250129829", "12", 2⟩, ⟨"§ 8, stk. 1", "A20250129829", "12", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20190022505

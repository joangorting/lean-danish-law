import DkLaw.Basic
import DkLaw.D.A20260042029

namespace DkLaw.C.B20260118005
open DkLaw

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 35, stk. 2", "A20260042029", "36", 3⟩, ⟨"§ 35, stk. 2", "A20260042029", "36", 4⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

end DkLaw.C.B20260118005

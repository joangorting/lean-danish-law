import DkLaw.Basic
import DkLaw.D.A20260066729

namespace DkLaw.C.B20190000605
open DkLaw

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20260066729", "69", 0⟩, ⟨"§ 4, stk. 3", "A20260066729", "69", 0⟩, ⟨"§ 5, stk. 2", "A20260066729", "69", 0⟩, ⟨"§ 5, stk. 3", "A20260066729", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "70 c", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20190000605

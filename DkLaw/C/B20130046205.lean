import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20130046205
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20190121729", "69", 1⟩, ⟨"§ 1, stk. 2", "A20190121729", "57", 0⟩, ⟨"§ 2, stk. 1", "A20190121729", "69", 1⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 3⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20130046205

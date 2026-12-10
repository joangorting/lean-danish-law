import DkLaw.Basic
import DkLaw.D.A20250099529
import DkLaw.D.A20250129429

namespace DkLaw.C.A19950044030
open DkLaw

def extRefs_A20250099529_0 : List ExtParaRef := [⟨"§ 14, stk. 1", "A20250099529", "8", 0⟩]
def expectedExtFaults_A20250099529_0 : List ParaFault := []
theorem ext_verified_A20250099529_0 : checkExtParaRefsTo DkLaw.D.A20250099529.law extRefs_A20250099529_0 = expectedExtFaults_A20250099529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 12", "A20250129429", "152", 0⟩, ⟨"§ 12", "A20250129429", "152 d", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

end DkLaw.C.A19950044030

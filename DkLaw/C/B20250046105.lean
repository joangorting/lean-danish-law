import DkLaw.Basic
import DkLaw.D.A20250005230

namespace DkLaw.C.B20250046105
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"§ 7, stk. 3", "A20250005230", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20250005230", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250005230", "65", 2⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

end DkLaw.C.B20250046105

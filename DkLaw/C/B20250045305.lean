import DkLaw.Basic
import DkLaw.D.A20250005230

namespace DkLaw.C.B20250045305
open DkLaw

def extRefs_A20250005230_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250005230", "22", 3⟩, ⟨"Indledning (hjemmel)", "A20250005230", "65", 2⟩]
def expectedExtFaults_A20250005230_0 : List ParaFault := []
theorem ext_verified_A20250005230_0 : checkExtParaRefsTo DkLaw.D.A20250005230.law extRefs_A20250005230_0 = expectedExtFaults_A20250005230_0 := by decide +kernel

end DkLaw.C.B20250045305

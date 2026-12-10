import DkLaw.Basic
import DkLaw.D.A20240104529

namespace DkLaw.C.B20220020505
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240104529", "2 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240104529", "2 c", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

end DkLaw.C.B20220020505

import DkLaw.Basic
import DkLaw.D.A20220087130

namespace DkLaw.C.B20250039605
open DkLaw

def extRefs_A20220087130_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220087130", "21", 2⟩, ⟨"Indledning (hjemmel)", "A20220087130", "26", 2⟩]
def expectedExtFaults_A20220087130_0 : List ParaFault := []
theorem ext_verified_A20220087130_0 : checkExtParaRefsTo DkLaw.D.A20220087130.law extRefs_A20220087130_0 = expectedExtFaults_A20220087130_0 := by decide +kernel

end DkLaw.C.B20250039605

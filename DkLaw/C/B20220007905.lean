import DkLaw.Basic
import DkLaw.D.A20070060829

namespace DkLaw.C.B20220007905
open DkLaw

def extRefs_A20070060829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20070060829", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20070060829", "5", 2⟩]
def expectedExtFaults_A20070060829_0 : List ParaFault := []
theorem ext_verified_A20070060829_0 : checkExtParaRefsTo DkLaw.D.A20070060829.law extRefs_A20070060829_0 = expectedExtFaults_A20070060829_0 := by decide +kernel

end DkLaw.C.B20220007905

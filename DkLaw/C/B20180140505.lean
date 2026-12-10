import DkLaw.Basic
import DkLaw.D.A20170038030

namespace DkLaw.C.B20180140505
open DkLaw

def extRefs_A20170038030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170038030", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20170038030", "13", 0⟩]
def expectedExtFaults_A20170038030_0 : List ParaFault := []
theorem ext_verified_A20170038030_0 : checkExtParaRefsTo DkLaw.D.A20170038030.law extRefs_A20170038030_0 = expectedExtFaults_A20170038030_0 := by decide +kernel

end DkLaw.C.B20180140505

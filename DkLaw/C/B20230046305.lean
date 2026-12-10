import DkLaw.Basic
import DkLaw.D.A20170041030

namespace DkLaw.C.B20230046305
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 1", "A20170041030", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20170041030", "24", 2⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

end DkLaw.C.B20230046305

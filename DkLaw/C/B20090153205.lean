import DkLaw.Basic
import DkLaw.D.A20090150030

namespace DkLaw.C.B20090153205
open DkLaw

def extRefs_A20090150030_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20090150030", "1", 2⟩]
def expectedExtFaults_A20090150030_0 : List ParaFault := []
theorem ext_verified_A20090150030_0 : checkExtParaRefsTo DkLaw.D.A20090150030.law extRefs_A20090150030_0 = expectedExtFaults_A20090150030_0 := by decide +kernel

end DkLaw.C.B20090153205

import DkLaw.Basic
import DkLaw.D.A20200218730

namespace DkLaw.C.B20210068705
open DkLaw

def extRefs_A20200218730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200218730", "4", 4⟩]
def expectedExtFaults_A20200218730_0 : List ParaFault := []
theorem ext_verified_A20200218730_0 : checkExtParaRefsTo DkLaw.D.A20200218730.law extRefs_A20200218730_0 = expectedExtFaults_A20200218730_0 := by decide +kernel

end DkLaw.C.B20210068705

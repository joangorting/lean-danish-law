import DkLaw.Basic
import DkLaw.D.A20190079729

namespace DkLaw.C.B20190154705
open DkLaw

def extRefs_A20190079729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190079729", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20190079729", "7", 4⟩]
def expectedExtFaults_A20190079729_0 : List ParaFault := []
theorem ext_verified_A20190079729_0 : checkExtParaRefsTo DkLaw.D.A20190079729.law extRefs_A20190079729_0 = expectedExtFaults_A20190079729_0 := by decide +kernel

end DkLaw.C.B20190154705

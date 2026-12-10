import DkLaw.Basic
import DkLaw.D.A20210034729

namespace DkLaw.C.B20190068505
open DkLaw

def extRefs_A20210034729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20210034729", "1", 2⟩, ⟨"Indledning (hjemmel)", "A20210034729", "2", 3⟩]
def expectedExtFaults_A20210034729_0 : List ParaFault := []
theorem ext_verified_A20210034729_0 : checkExtParaRefsTo DkLaw.D.A20210034729.law extRefs_A20210034729_0 = expectedExtFaults_A20210034729_0 := by decide +kernel

end DkLaw.C.B20190068505

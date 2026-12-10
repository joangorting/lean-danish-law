import DkLaw.Basic
import DkLaw.D.A20230018229

namespace DkLaw.C.B20180108705
open DkLaw

def extRefs_A20230018229_0 : List ExtParaRef := [⟨"§ 3", "A20230018229", "2", 2⟩, ⟨"§ 3", "A20230018229", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20230018229", "2", 4⟩]
def expectedExtFaults_A20230018229_0 : List ParaFault := []
theorem ext_verified_A20230018229_0 : checkExtParaRefsTo DkLaw.D.A20230018229.law extRefs_A20230018229_0 = expectedExtFaults_A20230018229_0 := by decide +kernel

end DkLaw.C.B20180108705

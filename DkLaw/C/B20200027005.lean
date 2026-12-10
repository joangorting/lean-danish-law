import DkLaw.Basic
import DkLaw.D.A20180069030

namespace DkLaw.C.B20200027005
open DkLaw

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 1", "A20180069030", "6", 1⟩, ⟨"§ 5, stk. 3", "A20180069030", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20180069030", "6", 3⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

end DkLaw.C.B20200027005

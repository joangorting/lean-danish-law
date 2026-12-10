import DkLaw.Basic
import DkLaw.D.A20180069030

namespace DkLaw.C.B20190019205
open DkLaw

def extRefs_A20180069030_0 : List ExtParaRef := [⟨"§ 2", "A20180069030", "2", 2⟩, ⟨"§ 5, stk. 4", "A20180069030", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20180069030", "8", 0⟩]
def expectedExtFaults_A20180069030_0 : List ParaFault := []
theorem ext_verified_A20180069030_0 : checkExtParaRefsTo DkLaw.D.A20180069030.law extRefs_A20180069030_0 = expectedExtFaults_A20180069030_0 := by decide +kernel

end DkLaw.C.B20190019205

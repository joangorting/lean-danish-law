import DkLaw.Basic
import DkLaw.D.A20080091529

namespace DkLaw.C.B20210115305
open DkLaw

def extRefs_A20080091529_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20080091529", "4", 0⟩, ⟨"§ 2, stk. 3", "A20080091529", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20080091529", "4", 2⟩]
def expectedExtFaults_A20080091529_0 : List ParaFault := []
theorem ext_verified_A20080091529_0 : checkExtParaRefsTo DkLaw.D.A20080091529.law extRefs_A20080091529_0 = expectedExtFaults_A20080091529_0 := by decide +kernel

end DkLaw.C.B20210115305

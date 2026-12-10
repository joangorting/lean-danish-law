import DkLaw.Basic
import DkLaw.D.A20260095329

namespace DkLaw.C.B20140154905
open DkLaw

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "9 a", 2⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 a", 2⟩, ⟨"§ 2, stk. 2", "A20260095329", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 a", 9⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20140154905

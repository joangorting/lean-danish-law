import DkLaw.Basic
import DkLaw.D.A20260038329

namespace DkLaw.C.B20130105605
open DkLaw

def extRefs_A20260038329_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260038329", "2", 7⟩, ⟨"§ 2, stk. 4", "A20260038329", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20260038329", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20260038329", "18", 2⟩]
def expectedExtFaults_A20260038329_0 : List ParaFault := []
theorem ext_verified_A20260038329_0 : checkExtParaRefsTo DkLaw.D.A20260038329.law extRefs_A20260038329_0 = expectedExtFaults_A20260038329_0 := by decide +kernel

end DkLaw.C.B20130105605

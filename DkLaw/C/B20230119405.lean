import DkLaw.Basic
import DkLaw.D.A20260098329

namespace DkLaw.C.B20230119405
open DkLaw

def extRefs_A20260098329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098329", "4 a", 0⟩, ⟨"§ 1, stk. 2", "A20260098329", "9", 0⟩, ⟨"§ 1, stk. 3", "A20260098329", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20260098329", "4 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260098329", "9", 5⟩, ⟨"Indledning (hjemmel)", "A20260098329", "10", 2⟩]
def expectedExtFaults_A20260098329_0 : List ParaFault := []
theorem ext_verified_A20260098329_0 : checkExtParaRefsTo DkLaw.D.A20260098329.law extRefs_A20260098329_0 = expectedExtFaults_A20260098329_0 := by decide +kernel

end DkLaw.C.B20230119405

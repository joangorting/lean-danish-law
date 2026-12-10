import DkLaw.Basic
import DkLaw.D.A20260066329

namespace DkLaw.C.B20190012905
open DkLaw

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066329", "13", 1⟩, ⟨"§ 2, stk. 1", "A20260066329", "13", 3⟩, ⟨"§ 2, stk. 3", "A20260066329", "19", 2⟩, ⟨"§ 2, stk. 3", "A20260066329", "6", 0⟩, ⟨"§ 2, stk. 3", "A20260066329", "9", 0⟩, ⟨"§ 2, stk. 3", "A20260066329", "8 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260066329", "14", 0⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20190012905

import DkLaw.Basic
import DkLaw.D.A20260066329

namespace DkLaw.C.B20190028905
open DkLaw

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260066329", "58 d", 1⟩, ⟨"§ 1, stk. 1", "A20260066329", "58 d", 3⟩, ⟨"§ 1, stk. 1", "A20260066329", "58 d", 4⟩, ⟨"§ 5, stk. 2", "A20260066329", "11 a", 1⟩, ⟨"§ 5, stk. 2", "A20260066329", "19", 0⟩, ⟨"§ 7, stk. 1", "A20260066329", "13", 4⟩, ⟨"§ 10", "A20260066329", "11 a", 1⟩, ⟨"§ 13, stk. 2", "A20260066329", "11 a", 0⟩, ⟨"§ 14", "A20260066329", "13", 1⟩, ⟨"§ 16, stk. 1", "A20260066329", "19", 3⟩, ⟨"§ 20", "A20260066329", "19", 2⟩, ⟨"§ 20", "A20260066329", "6", 0⟩, ⟨"§ 20", "A20260066329", "8 a", 0⟩, ⟨"§ 20", "A20260066329", "9", 0⟩, ⟨"§ 21, stk. 1", "A20260066329", "18", 3⟩, ⟨"§ 24", "A20260066329", "58 b", 1⟩, ⟨"Indledning (hjemmel)", "A20260066329", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20260066329", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20260066329", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20260066329", "13", 5⟩, ⟨"Indledning (hjemmel)", "A20260066329", "20", 3⟩, ⟨"Indledning (hjemmel)", "A20260066329", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20260066329", "58 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260066329", "66", 0⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20190028905

import DkLaw.Basic
import DkLaw.D.A20260066329

namespace DkLaw.C.B20190056505
open DkLaw

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066329", "13", 1⟩, ⟨"§ 2, stk. 1", "A20260066329", "13", 3⟩, ⟨"§ 2, stk. 3", "A20260066329", "19", 2⟩, ⟨"§ 2, stk. 3", "A20260066329", "6", 0⟩, ⟨"§ 2, stk. 3", "A20260066329", "8 a", 0⟩, ⟨"§ 2, stk. 3", "A20260066329", "9", 0⟩, ⟨"§ 2, stk. 3", "A20260066329", "13", 1⟩, ⟨"§ 2, stk. 3", "A20260066329", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20260066329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20260066329", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20260066329", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20260066329", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20260066329", "20", 3⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20190056505

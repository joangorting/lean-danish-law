import DkLaw.Basic
import DkLaw.D.A20260042029

namespace DkLaw.C.B20190047905
open DkLaw

def extRefs_A20260042029_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260042029", "9", 3⟩, ⟨"§ 11", "A20260042029", "36", 3⟩, ⟨"§ 11", "A20260042029", "36", 4⟩, ⟨"§ 17, stk. 1", "A20260042029", "40", 1⟩, ⟨"Indledning (hjemmel)", "A20260042029", "10", 5⟩, ⟨"Indledning (hjemmel)", "A20260042029", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20260042029", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20260042029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20260042029", "35", 6⟩, ⟨"Indledning (hjemmel)", "A20260042029", "36", 5⟩, ⟨"Indledning (hjemmel)", "A20260042029", "40", 2⟩, ⟨"Indledning (hjemmel)", "A20260042029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20260042029", "48", 2⟩]
def expectedExtFaults_A20260042029_0 : List ParaFault := []
theorem ext_verified_A20260042029_0 : checkExtParaRefsTo DkLaw.D.A20260042029.law extRefs_A20260042029_0 = expectedExtFaults_A20260042029_0 := by decide +kernel

end DkLaw.C.B20190047905

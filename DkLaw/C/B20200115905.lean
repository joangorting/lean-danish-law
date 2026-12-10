import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20200115905
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1", "A20200135029", "47", 0⟩, ⟨"§ 6, stk. 1", "A20200135029", "11", 2⟩, ⟨"§ 6, stk. 1", "A20200135029", "45", 1⟩, ⟨"§ 6, stk. 1", "A20200135029", "45", 2⟩, ⟨"§ 6, stk. 1", "A20200135029", "47", 4⟩, ⟨"§ 6, stk. 1", "A20200135029", "45", 6⟩, ⟨"§ 15", "A20200135029", "48", 2⟩, ⟨"§ 19, stk. 2", "A20200135029", "50", 2⟩, ⟨"§ 19, stk. 2", "A20200135029", "50", 3⟩, ⟨"§ 21", "A20200135029", "50", 2⟩, ⟨"§ 21", "A20200135029", "48", 0⟩, ⟨"§ 22, stk. 1", "A20200135029", "50", 2⟩, ⟨"§ 22, stk. 1", "A20200135029", "50", 3⟩, ⟨"§ 22, stk. 1", "A20200135029", "39", 4⟩, ⟨"§ 22, stk. 1", "A20200135029", "47", 1⟩, ⟨"§ 22, stk. 1", "A20200135029", "47", 2⟩, ⟨"§ 22, stk. 2", "A20200135029", "93", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "46", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "47", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "47", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "48", 1⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20200115905

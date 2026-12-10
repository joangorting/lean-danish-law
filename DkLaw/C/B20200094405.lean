import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20200094405
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20200135029", "12", 0⟩, ⟨"§ 1, stk. 2", "A20200135029", "31", 0⟩, ⟨"§ 1, stk. 2", "A20200135029", "38 a", 0⟩, ⟨"§ 1, stk. 2", "A20200135029", "11", 2⟩, ⟨"§ 1, stk. 2", "A20200135029", "45", 1⟩, ⟨"§ 1, stk. 2", "A20200135029", "45", 2⟩, ⟨"§ 1, stk. 3", "A20200135029", "12", 0⟩, ⟨"§ 1, stk. 3", "A20200135029", "31", 0⟩, ⟨"§ 1, stk. 3", "A20200135029", "38 a", 0⟩, ⟨"§ 1, stk. 4", "A20200135029", "11", 2⟩, ⟨"§ 1, stk. 4", "A20200135029", "45", 1⟩, ⟨"§ 1, stk. 4", "A20200135029", "45", 2⟩, ⟨"§ 8", "A20200135029", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "48", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20200094405

import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20210151705
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20200135029", "45", 1⟩, ⟨"§ 2, stk. 1", "A20200135029", "45", 2⟩, ⟨"§ 2, stk. 1", "A20200135029", "45", 6⟩, ⟨"§ 31", "A20200135029", "50", 0⟩, ⟨"§ 41", "A20200135029", "50", 1⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45", 7⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "47", 4⟩, ⟨"Indledning (hjemmel)", "A20200135029", "47", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "48", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "92 a", 1⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20210151705

import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20210040405
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 2", "A20230069029", "15", 0⟩, ⟨"§ 7, stk. 2", "A20230069029", "72", 0⟩, ⟨"§ 7, stk. 2", "A20230069029", "9", 0⟩, ⟨"§ 7, stk. 2", "A20230069029", "26", 0⟩, ⟨"§ 7, stk. 2", "A20230069029", "27", 0⟩, ⟨"§ 8, stk. 2", "A20230069029", "4", 0⟩, ⟨"§ 31", "A20230069029", "50", 0⟩, ⟨"§ 31", "A20230069029", "56", 2⟩, ⟨"§ 31", "A20230069029", "59", 0⟩, ⟨"§ 41", "A20230069029", "62", 0⟩, ⟨"§ 41", "A20230069029", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "65", 3⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20210040405

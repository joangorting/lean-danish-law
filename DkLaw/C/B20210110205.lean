import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20210110205
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20230069029", "4", 0⟩, ⟨"§ 4, stk. 3", "A20230069029", "39", 0⟩, ⟨"§ 8, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 23", "A20230069029", "50", 0⟩, ⟨"§ 23", "A20230069029", "56", 2⟩, ⟨"§ 23", "A20230069029", "59", 0⟩, ⟨"§ 29", "A20230069029", "62", 0⟩, ⟨"§ 29", "A20230069029", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "65", 3⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20210110205

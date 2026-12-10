import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20220100805
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 2", "A20230069029", "43", 0⟩, ⟨"§ 6, stk. 1", "A20230069029", "39", 0⟩, ⟨"§ 6, stk. 2", "A20230069029", "4", 0⟩, ⟨"§ 7, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 23", "A20230069029", "50", 0⟩, ⟨"§ 23", "A20230069029", "56", 2⟩, ⟨"§ 23", "A20230069029", "59", 0⟩, ⟨"§ 29", "A20230069029", "62", 0⟩, ⟨"§ 29", "A20230069029", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20220100805

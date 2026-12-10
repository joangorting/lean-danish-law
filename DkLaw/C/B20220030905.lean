import DkLaw.Basic
import DkLaw.D.A20230069029
import DkLaw.D.A20250099429

namespace DkLaw.C.B20220030905
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 3", "A20230069029", "43", 0⟩, ⟨"§ 11, stk. 3", "A20230069029", "72", 0⟩, ⟨"§ 11, stk. 3", "A20230069029", "9", 0⟩, ⟨"§ 11, stk. 3", "A20230069029", "26", 0⟩, ⟨"§ 11, stk. 3", "A20230069029", "27", 0⟩, ⟨"§ 15, stk. 3", "A20230069029", "4", 0⟩, ⟨"§ 21, stk. 4", "A20230069029", "4", 0⟩, ⟨"§ 34", "A20230069029", "50", 0⟩, ⟨"§ 34", "A20230069029", "56", 2⟩, ⟨"§ 34", "A20230069029", "59", 0⟩, ⟨"§ 43", "A20230069029", "62", 0⟩, ⟨"§ 43", "A20230069029", "63", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "46", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_A20250099429_0 : List ExtParaRef := [⟨"§ 18, stk. 2", "A20250099429", "3", 0⟩, ⟨"§ 18, stk. 2", "A20250099429", "18", 1⟩, ⟨"§ 18, stk. 2", "A20250099429", "20", 0⟩]
def expectedExtFaults_A20250099429_0 : List ParaFault := []
theorem ext_verified_A20250099429_0 : checkExtParaRefsTo DkLaw.D.A20250099429.law extRefs_A20250099429_0 = expectedExtFaults_A20250099429_0 := by decide +kernel

end DkLaw.C.B20220030905

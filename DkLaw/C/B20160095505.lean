import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20160095505
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20230069029", "3", 0⟩, ⟨"§ 4, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 11, stk. 1", "A20230069029", "57", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 3⟩, ⟨"Indledning (hjemmel)", "A20230069029", "29 a", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "57", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "59", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20160095505

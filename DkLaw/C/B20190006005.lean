import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20190006005
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 1", "A20230069029", "6", 1⟩, ⟨"§ 1", "A20230069029", "11", 1⟩, ⟨"§ 1", "A20230069029", "38", 0⟩, ⟨"§ 6, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 6, stk. 1", "A20230069029", "8", 0⟩, ⟨"§ 6, stk. 1", "A20230069029", "10", 0⟩, ⟨"§ 7", "A20230069029", "39", 1⟩, ⟨"§ 8, stk. 2", "A20230069029", "8", 0⟩, ⟨"§ 8, stk. 2", "A20230069029", "10", 0⟩, ⟨"§ 9, stk. 1", "A20230069029", "4", 0⟩, ⟨"§ 12", "A20230069029", "8", 0⟩, ⟨"§ 12", "A20230069029", "11", 1⟩, ⟨"§ 12", "A20230069029", "39 a", 0⟩, ⟨"§ 13", "A20230069029", "26", 0⟩, ⟨"§ 13", "A20230069029", "28", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "11 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "28 a", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "43", 0⟩, ⟨"Indledning (hjemmel)", "A20230069029", "65", 0⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20190006005

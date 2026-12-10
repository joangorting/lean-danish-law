import DkLaw.Basic
import DkLaw.D.A20230069029
import DkLaw.D.B20230109805

namespace DkLaw.C.B20250077105
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230069029", "11", 2⟩, ⟨"§ 5", "A20230069029", "8", 0⟩, ⟨"§ 5", "A20230069029", "10", 0⟩, ⟨"§ 6", "A20230069029", "11", 2⟩, ⟨"§ 7", "A20230069029", "8", 0⟩, ⟨"§ 7", "A20230069029", "10", 0⟩, ⟨"§ 9, stk. 3", "A20230069029", "38", 0⟩, ⟨"§ 9, stk. 3", "A20230069029", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

def extRefs_B20230109805_0 : List ExtParaRef := [⟨"§ 8, stk. 1", "B20230109805", "6", 0⟩]
def expectedExtFaults_B20230109805_0 : List ParaFault := []
theorem ext_verified_B20230109805_0 : checkExtParaRefsTo DkLaw.D.B20230109805.law extRefs_B20230109805_0 = expectedExtFaults_B20230109805_0 := by decide +kernel

end DkLaw.C.B20250077105

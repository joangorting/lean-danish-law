import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20250077005
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 1", "A20230069029", "3", 0⟩, ⟨"§ 1", "A20230069029", "4", 0⟩, ⟨"§ 1", "A20230069029", "6", 0⟩, ⟨"§ 1", "A20230069029", "12", 0⟩, ⟨"§ 1", "A20230069029", "37", 0⟩, ⟨"§ 1", "A20230069029", "38", 0⟩, ⟨"§ 1", "A20230069029", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "45", 1⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20250077005

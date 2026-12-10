import DkLaw.Basic
import DkLaw.D.A20250150029

namespace DkLaw.C.B20170130705
open DkLaw

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1", "A20250150029", "9 c", 0⟩, ⟨"§ 2", "A20250150029", "9 c", 3⟩, ⟨"§ 3", "A20250150029", "9 c", 4⟩, ⟨"§ 4", "A20250150029", "9 b", 0⟩, ⟨"§ 12", "A20250150029", "9 c", 0⟩, ⟨"§ 12", "A20250150029", "1", 0⟩, ⟨"§ 13", "A20250150029", "9 b", 4⟩, ⟨"Indledning (hjemmel)", "A20250150029", "9 b", 4⟩, ⟨"Indledning (hjemmel)", "A20250150029", "9 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250150029", "9 c", 3⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20170130705

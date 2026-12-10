import DkLaw.Basic
import DkLaw.D.A20250113529

namespace DkLaw.C.B20240003005
open DkLaw

def extRefs_A20250113529_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250113529", "33", 0⟩, ⟨"§ 2, stk. 1", "A20250113529", "34", 0⟩, ⟨"§ 4", "A20250113529", "75", 1⟩, ⟨"§ 10", "A20250113529", "78", 4⟩, ⟨"§ 10", "A20250113529", "78", 5⟩, ⟨"§ 11, stk. 2", "A20250113529", "78", 4⟩, ⟨"§ 11, stk. 2", "A20250113529", "78", 5⟩, ⟨"§ 13", "A20250113529", "75", 1⟩, ⟨"§ 19", "A20250113529", "75", 2⟩, ⟨"§ 27", "A20250113529", "75", 2⟩, ⟨"§ 28", "A20250113529", "75", 2⟩, ⟨"Indledning (hjemmel)", "A20250113529", "75", 4⟩]
def expectedExtFaults_A20250113529_0 : List ParaFault := []
theorem ext_verified_A20250113529_0 : checkExtParaRefsTo DkLaw.D.A20250113529.law extRefs_A20250113529_0 = expectedExtFaults_A20250113529_0 := by decide +kernel

end DkLaw.C.B20240003005

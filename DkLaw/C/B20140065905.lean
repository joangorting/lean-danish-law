import DkLaw.Basic
import DkLaw.D.A20220150729

namespace DkLaw.C.B20140065905
open DkLaw

def extRefs_A20220150729_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20220150729", "2", 1⟩, ⟨"§ 1, stk. 2", "A20220150729", "2", 4⟩, ⟨"§ 1, stk. 2", "A20220150729", "2", 2⟩, ⟨"§ 1, stk. 2", "A20220150729", "18", 3⟩, ⟨"§ 1, stk. 2", "A20220150729", "18", 2⟩, ⟨"§ 1, stk. 3", "A20220150729", "3", 2⟩, ⟨"§ 1, stk. 3", "A20220150729", "4", 2⟩, ⟨"§ 1, stk. 3", "A20220150729", "17 a", 1⟩, ⟨"§ 1, stk. 3", "A20220150729", "17 a", 2⟩, ⟨"§ 1, stk. 3", "A20220150729", "17 a", 3⟩, ⟨"§ 2, stk. 2", "A20220150729", "2", 1⟩, ⟨"§ 2, stk. 2", "A20220150729", "2", 4⟩, ⟨"§ 2, stk. 2", "A20220150729", "3", 2⟩, ⟨"§ 2, stk. 2", "A20220150729", "4", 2⟩, ⟨"§ 2, stk. 2", "A20220150729", "18", 3⟩, ⟨"§ 2, stk. 3", "A20220150729", "17 a", 0⟩, ⟨"Indledning (hjemmel)", "A20220150729", "17 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220150729", "17 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220150729", "17 a", 3⟩]
def expectedExtFaults_A20220150729_0 : List ParaFault := []
theorem ext_verified_A20220150729_0 : checkExtParaRefsTo DkLaw.D.A20220150729.law extRefs_A20220150729_0 = expectedExtFaults_A20220150729_0 := by decide +kernel

end DkLaw.C.B20140065905

import DkLaw.Basic
import DkLaw.D.A20250101729

namespace DkLaw.C.B20220132105
open DkLaw

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250101729", "29 e", 0⟩, ⟨"§ 1, stk. 2", "A20250101729", "29 e", 1⟩, ⟨"§ 1, stk. 2", "A20250101729", "29 e", 6⟩, ⟨"§ 2", "A20250101729", "29 j", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "29 e", 6⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20220132105

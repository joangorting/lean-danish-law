import DkLaw.Basic
import DkLaw.D.A20250101729

namespace DkLaw.C.B20210226905
open DkLaw

def extRefs_A20250101729_0 : List ExtParaRef := [⟨"§ 2, stk. 4", "A20250101729", "17 b", 1⟩, ⟨"§ 4", "A20250101729", "17 b", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "17 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 1⟩, ⟨"Indledning (hjemmel)", "A20250101729", "38", 2⟩]
def expectedExtFaults_A20250101729_0 : List ParaFault := []
theorem ext_verified_A20250101729_0 : checkExtParaRefsTo DkLaw.D.A20250101729.law extRefs_A20250101729_0 = expectedExtFaults_A20250101729_0 := by decide +kernel

end DkLaw.C.B20210226905

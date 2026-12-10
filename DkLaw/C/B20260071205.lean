import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20260071205
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 1", "A20190121729", "37", 2⟩, ⟨"§ 2, stk. 1", "A20190121729", "37", 1⟩, ⟨"§ 2, stk. 2", "A20190121729", "37", 4⟩, ⟨"§ 5, stk. 1", "A20190121729", "37", 4⟩, ⟨"§ 20, stk. 1", "A20190121729", "37", 2⟩, ⟨"Indledning (hjemmel)", "A20190121729", "37", 5⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 3⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20260071205

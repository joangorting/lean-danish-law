import DkLaw.Basic
import DkLaw.D.A20190121729

namespace DkLaw.C.B20160091905
open DkLaw

def extRefs_A20190121729_0 : List ExtParaRef := [⟨"§ 3", "A20190121729", "4", 0⟩, ⟨"§ 6, stk. 2", "A20190121729", "12", 3⟩, ⟨"Indledning (hjemmel)", "A20190121729", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20190121729", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 1⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 2⟩, ⟨"Indledning (hjemmel)", "A20190121729", "78", 3⟩]
def expectedExtFaults_A20190121729_0 : List ParaFault := []
theorem ext_verified_A20190121729_0 : checkExtParaRefsTo DkLaw.D.A20190121729.law extRefs_A20190121729_0 = expectedExtFaults_A20190121729_0 := by decide +kernel

end DkLaw.C.B20160091905

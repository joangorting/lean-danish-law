import DkLaw.Basic
import DkLaw.D.A20260020729

namespace DkLaw.C.B20160031405
open DkLaw

def extRefs_A20260020729_0 : List ExtParaRef := [⟨"§ 1", "A20260020729", "115 a", 0⟩, ⟨"§ 3, stk. 2", "A20260020729", "129", 4⟩, ⟨"§ 4, stk. 1", "A20260020729", "115 a", 0⟩, ⟨"§ 15, stk. 1", "A20260020729", "129", 4⟩, ⟨"Indledning (hjemmel)", "A20260020729", "129", 4⟩, ⟨"Indledning (hjemmel)", "A20260020729", "143", 3⟩]
def expectedExtFaults_A20260020729_0 : List ParaFault := []
theorem ext_verified_A20260020729_0 : checkExtParaRefsTo DkLaw.D.A20260020729.law extRefs_A20260020729_0 = expectedExtFaults_A20260020729_0 := by decide +kernel

end DkLaw.C.B20160031405

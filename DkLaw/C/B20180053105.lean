import DkLaw.Basic
import DkLaw.D.A20240032729

namespace DkLaw.C.B20180053105
open DkLaw

def extRefs_A20240032729_0 : List ExtParaRef := [⟨"§ 9, stk. 2", "A20240032729", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20240032729", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20240032729", "17", 2⟩]
def expectedExtFaults_A20240032729_0 : List ParaFault := []
theorem ext_verified_A20240032729_0 : checkExtParaRefsTo DkLaw.D.A20240032729.law extRefs_A20240032729_0 = expectedExtFaults_A20240032729_0 := by decide +kernel

end DkLaw.C.B20180053105

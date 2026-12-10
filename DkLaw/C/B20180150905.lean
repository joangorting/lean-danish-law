import DkLaw.Basic
import DkLaw.D.A20240105129

namespace DkLaw.C.B20180150905
open DkLaw

def extRefs_A20240105129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240105129", "4", 1⟩, ⟨"§ 1, stk. 2", "A20240105129", "36", 4⟩, ⟨"Indledning (hjemmel)", "A20240105129", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20240105129", "34", 0⟩, ⟨"Indledning (hjemmel)", "A20240105129", "35", 3⟩]
def expectedExtFaults_A20240105129_0 : List ParaFault := []
theorem ext_verified_A20240105129_0 : checkExtParaRefsTo DkLaw.D.A20240105129.law extRefs_A20240105129_0 = expectedExtFaults_A20240105129_0 := by decide +kernel

end DkLaw.C.B20180150905

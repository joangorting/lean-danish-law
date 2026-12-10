import DkLaw.Basic
import DkLaw.D.A20260026230

namespace DkLaw.C.B20260028105
open DkLaw

def extRefs_A20260026230_0 : List ExtParaRef := [⟨"§ 1", "A20260026230", "4", 0⟩, ⟨"§ 2, stk. 1", "A20260026230", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20260026230", "4", 0⟩]
def expectedExtFaults_A20260026230_0 : List ParaFault := []
theorem ext_verified_A20260026230_0 : checkExtParaRefsTo DkLaw.D.A20260026230.law extRefs_A20260026230_0 = expectedExtFaults_A20260026230_0 := by decide +kernel

end DkLaw.C.B20260028105

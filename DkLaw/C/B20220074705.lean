import DkLaw.Basic
import DkLaw.D.A20220034230

namespace DkLaw.C.B20220074705
open DkLaw

def extRefs_A20220034230_0 : List ExtParaRef := [⟨"§ 2", "A20220034230", "69", 6⟩, ⟨"§ 7, stk. 2", "A20220034230", "35", 0⟩, ⟨"§ 7, stk. 2", "A20220034230", "37", 0⟩, ⟨"Indledning (hjemmel)", "A20220034230", "34", 8⟩]
def expectedExtFaults_A20220034230_0 : List ParaFault := []
theorem ext_verified_A20220034230_0 : checkExtParaRefsTo DkLaw.D.A20220034230.law extRefs_A20220034230_0 = expectedExtFaults_A20220034230_0 := by decide +kernel

end DkLaw.C.B20220074705

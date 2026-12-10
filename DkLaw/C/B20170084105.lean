import DkLaw.Basic
import DkLaw.D.A20180083129

namespace DkLaw.C.B20170084105
open DkLaw

def extRefs_A20180083129_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20180083129", "32", 3⟩, ⟨"§ 2", "A20180083129", "32", 3⟩, ⟨"§ 11", "A20180083129", "32", 3⟩, ⟨"§ 15, stk. 1", "A20180083129", "32", 3⟩, ⟨"§ 17, stk. 2", "A20180083129", "32", 3⟩]
def expectedExtFaults_A20180083129_0 : List ParaFault := []
theorem ext_verified_A20180083129_0 : checkExtParaRefsTo DkLaw.D.A20180083129.law extRefs_A20180083129_0 = expectedExtFaults_A20180083129_0 := by decide +kernel

end DkLaw.C.B20170084105

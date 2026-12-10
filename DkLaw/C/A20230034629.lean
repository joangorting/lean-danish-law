import DkLaw.Basic
import DkLaw.D.A20220022129

namespace DkLaw.C.A20230034629
open DkLaw

def extRefs_A20220022129_0 : List ExtParaRef := [⟨"§ 33 b, stk. 1", "A20220022129", "3", 3⟩, ⟨"§ 33 b, stk. 2", "A20220022129", "3", 3⟩, ⟨"§ 33 b, stk. 3", "A20220022129", "3", 3⟩]
def expectedExtFaults_A20220022129_0 : List ParaFault := []
theorem ext_verified_A20220022129_0 : checkExtParaRefsTo DkLaw.D.A20220022129.law extRefs_A20220022129_0 = expectedExtFaults_A20220022129_0 := by decide +kernel

end DkLaw.C.A20230034629

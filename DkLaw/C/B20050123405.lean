import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230033929

namespace DkLaw.C.B20050123405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "97", 0⟩, ⟨"§ 1, stk. 1", "A20230033929", "98", 1⟩, ⟨"§ 1, stk. 2", "A20230033929", "98", 1⟩, ⟨"§ 2, stk. 1", "A20230033929", "97", 0⟩, ⟨"§ 2, stk. 2", "A20230033929", "98", 2⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20050123405

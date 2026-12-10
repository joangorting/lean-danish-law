import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230033929

namespace DkLaw.C.B20160156605
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 17, stk. 1", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "101", 3⟩, ⟨"§ 1, stk. 2", "A20230033929", "101", 2⟩, ⟨"§ 1, stk. 3", "A20230033929", "101", 3⟩, ⟨"§ 2", "A20230033929", "101", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "101", 4⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20160156605

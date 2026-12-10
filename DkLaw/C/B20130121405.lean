import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20230033929

namespace DkLaw.C.B20130121405
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 18, stk. 1", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20230033929_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230033929", "96", 2⟩, ⟨"§ 1, stk. 1", "A20230033929", "98", 1⟩, ⟨"§ 1, stk. 2", "A20230033929", "98", 1⟩, ⟨"§ 1, stk. 3", "A20230033929", "98", 4⟩, ⟨"§ 2, stk. 1", "A20230033929", "96", 1⟩, ⟨"§ 2, stk. 2", "A20230033929", "98", 2⟩, ⟨"§ 5, stk. 4", "A20230033929", "72", 1⟩, ⟨"§ 12, stk. 4", "A20230033929", "72", 1⟩, ⟨"§ 15, stk. 1", "A20230033929", "102", 1⟩, ⟨"§ 19, stk. 2", "A20230033929", "72", 1⟩, ⟨"Indledning (hjemmel)", "A20230033929", "99", 0⟩]
def expectedExtFaults_A20230033929_0 : List ParaFault := []
theorem ext_verified_A20230033929_0 : checkExtParaRefsTo DkLaw.D.A20230033929.law extRefs_A20230033929_0 = expectedExtFaults_A20230033929_0 := by decide +kernel

end DkLaw.C.B20130121405

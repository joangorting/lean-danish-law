import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20160148305
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "10", 2⟩, ⟨"§ 19, stk. 2", "A20260043229", "10", 2⟩, ⟨"§ 19, stk. 3", "A20260043229", "10", 2⟩, ⟨"§ 19, stk. 4", "A20260043229", "10", 2⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046829", "11", 0⟩, ⟨"§ 5, stk. 2", "A20260046829", "11", 0⟩, ⟨"§ 19, stk. 2", "A20260046829", "11", 0⟩, ⟨"§ 19, stk. 3", "A20260046829", "11", 0⟩, ⟨"§ 19, stk. 4", "A20260046829", "11", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20160148305

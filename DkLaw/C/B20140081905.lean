import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260046829

namespace DkLaw.C.B20140081905
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260043229", "10", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260046829_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260046829", "11", 3⟩, ⟨"§ 1, stk. 2", "A20260046829", "11", 6⟩, ⟨"§ 2", "A20260046829", "3", 1⟩, ⟨"§ 2", "A20260046829", "11", 3⟩, ⟨"§ 2", "A20260046829", "11", 6⟩, ⟨"§ 6, stk. 1", "A20260046829", "11", 6⟩, ⟨"§ 6, stk. 2", "A20260046829", "183", 0⟩]
def expectedExtFaults_A20260046829_0 : List ParaFault := []
theorem ext_verified_A20260046829_0 : checkExtParaRefsTo DkLaw.D.A20260046829.law extRefs_A20260046829_0 = expectedExtFaults_A20260046829_0 := by decide +kernel

end DkLaw.C.B20140081905

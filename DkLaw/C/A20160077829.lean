import DkLaw.Basic
import DkLaw.D.A20200011629
import DkLaw.D.A20260028529

namespace DkLaw.C.A20160077829
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 62, stk. 1", "A20200011629", "2", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 11, stk. 4", "A20260028529", "40", 5⟩, ⟨"§ 11, stk. 4", "A20260028529", "40", 1⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.A20160077829

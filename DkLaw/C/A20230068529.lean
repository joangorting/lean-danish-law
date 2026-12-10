import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20200011629

namespace DkLaw.C.A20230068529
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 29, stk. 1", "A20160171530", "3", 1⟩, ⟨"§ 29, stk. 3", "A20160171530", "3", 1⟩, ⟨"§ 31, stk. 2", "A20160171530", "21", 2⟩, ⟨"§ 31, stk. 2", "A20160171530", "21", 3⟩, ⟨"§ 31, stk. 2", "A20160171530", "21", 4⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 14, stk. 2", "A20200011629", "24", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := []
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.A20230068529

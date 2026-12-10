import DkLaw.Basic
import DkLaw.D.A20240104329
import DkLaw.D.A20250011629

namespace DkLaw.C.B20240037505
open DkLaw

def extRefs_A20240104329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20240104329", "3", 0⟩, ⟨"§ 2, stk. 2", "A20240104329", "3", 0⟩]
def expectedExtFaults_A20240104329_0 : List ParaFault := []
theorem ext_verified_A20240104329_0 : checkExtParaRefsTo DkLaw.D.A20240104329.law extRefs_A20240104329_0 = expectedExtFaults_A20240104329_0 := by decide +kernel

def extRefs_A20250011629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20250011629", "192", 0⟩, ⟨"§ 2, stk. 1", "A20250011629", "191", 2⟩, ⟨"§ 2, stk. 2", "A20250011629", "193", 0⟩]
def expectedExtFaults_A20250011629_0 : List ParaFault := []
theorem ext_verified_A20250011629_0 : checkExtParaRefsTo DkLaw.D.A20250011629.law extRefs_A20250011629_0 = expectedExtFaults_A20250011629_0 := by decide +kernel

end DkLaw.C.B20240037505

import DkLaw.Basic
import DkLaw.D.A20230070329
import DkLaw.D.A20260089629

namespace DkLaw.C.A20230033929
open DkLaw

def extRefs_A20230070329_0 : List ExtParaRef := [⟨"§ 41, stk. 2", "A20230070329", "43 a", 1⟩]
def expectedExtFaults_A20230070329_0 : List ParaFault := []
theorem ext_verified_A20230070329_0 : checkExtParaRefsTo DkLaw.D.A20230070329.law extRefs_A20230070329_0 = expectedExtFaults_A20230070329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 43 c, stk. 1", "A20260089629", "202 a", 0⟩, ⟨"§ 43 c, stk. 1", "A20260089629", "202 c", 0⟩, ⟨"§ 43 c, stk. 2", "A20260089629", "202 b", 0⟩, ⟨"§ 43 c, stk. 2", "A20260089629", "202 c", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.A20230033929

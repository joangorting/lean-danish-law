import DkLaw.Basic
import DkLaw.D.A20200011629

namespace DkLaw.C.B19720004205
open DkLaw

def extRefs_A20200011629_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20200011629", "17", 3⟩, ⟨"§ 5", "A20200011629", "17", 2⟩, ⟨"§ 5", "A20200011629", "16", 1⟩, ⟨"§ 6, stk. 1", "A20200011629", "17", 3⟩, ⟨"§ 6, stk. 1", "A20200011629", "17", 1⟩, ⟨"§ 6, stk. 1", "A20200011629", "17", 2⟩, ⟨"§ 7, stk. 1", "A20200011629", "17", 3⟩, ⟨"§ 7, stk. 2", "A20200011629", "13", 0⟩, ⟨"§ 7, stk. 4", "A20200011629", "2", 0⟩]
def expectedExtFaults_A20200011629_0 : List ParaFault := [⟨"§ 1, stk. 3", "A20200011629 § 17, stk. 3", "stk_out_of_range"⟩, ⟨"§ 6, stk. 1", "A20200011629 § 17, stk. 3", "stk_out_of_range"⟩, ⟨"§ 7, stk. 1", "A20200011629 § 17, stk. 3", "stk_out_of_range"⟩, ⟨"§ 7, stk. 2", "A20200011629 § 13", "repealed_para"⟩]
theorem ext_verified_A20200011629_0 : checkExtParaRefsTo DkLaw.D.A20200011629.law extRefs_A20200011629_0 = expectedExtFaults_A20200011629_0 := by decide +kernel

end DkLaw.C.B19720004205

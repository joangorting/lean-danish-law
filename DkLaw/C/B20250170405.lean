import DkLaw.Basic
import DkLaw.D.A20260005629

namespace DkLaw.C.B20250170405
open DkLaw

def extRefs_A20260005629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260005629", "87", 2⟩, ⟨"§ 1, stk. 2", "A20260005629", "87", 2⟩, ⟨"§ 1, stk. 3", "A20260005629", "87", 4⟩, ⟨"§ 4", "A20260005629", "88", 8⟩, ⟨"§ 5, stk. 1", "A20260005629", "88", 7⟩, ⟨"§ 5, stk. 1", "A20260005629", "42", 4⟩, ⟨"§ 5, stk. 3", "A20260005629", "177", 0⟩, ⟨"§ 6, stk. 1", "A20260005629", "89", 1⟩, ⟨"§ 6, stk. 1", "A20260005629", "89", 2⟩, ⟨"§ 6, stk. 2", "A20260005629", "89", 2⟩, ⟨"§ 6, stk. 4", "A20260005629", "89", 2⟩, ⟨"§ 6, stk. 5", "A20260005629", "89", 3⟩, ⟨"§ 7, stk. 1", "A20260005629", "94", 1⟩]
def expectedExtFaults_A20260005629_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20260005629 § 42, stk. 4", "stk_out_of_range"⟩]
theorem ext_verified_A20260005629_0 : checkExtParaRefsTo DkLaw.D.A20260005629.law extRefs_A20260005629_0 = expectedExtFaults_A20260005629_0 := by decide +kernel

end DkLaw.C.B20250170405

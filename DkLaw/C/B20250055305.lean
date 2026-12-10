import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250055305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 19", "A20140043329", "27", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1", "A20260089629", "97", 0⟩, ⟨"§ 2, stk. 1", "A20260089629", "98 a", 1⟩, ⟨"§ 2, stk. 1", "A20260089629", "98 a", 2⟩, ⟨"§ 2, stk. 1", "A20260089629", "98 a", 3⟩, ⟨"§ 3", "A20260089629", "98", 2⟩, ⟨"§ 3", "A20260089629", "108", 2⟩, ⟨"§ 7", "A20260089629", "98", 3⟩, ⟨"§ 7", "A20260089629", "108", 2⟩, ⟨"§ 9, stk. 1", "A20260089629", "98 a", 5⟩, ⟨"§ 9, stk. 3", "A20260089629", "94", 1⟩, ⟨"§ 9, stk. 4", "A20260089629", "95", 2⟩, ⟨"§ 9, stk. 5", "A20260089629", "95", 2⟩, ⟨"§ 9, stk. 5", "A20260089629", "95", 3⟩, ⟨"§ 11, stk. 1", "A20260089629", "108", 2⟩, ⟨"§ 11, stk. 1", "A20260089629", "98 a", 5⟩, ⟨"§ 11, stk. 3", "A20260089629", "107", 1⟩, ⟨"§ 15, stk. 1", "A20260089629", "100 a", 1⟩, ⟨"§ 15, stk. 2", "A20260089629", "100 a", 2⟩, ⟨"§ 17, stk. 2", "A20260089629", "98", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "98", 4⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250055305

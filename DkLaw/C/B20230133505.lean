import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20230133505
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250125029", "18", 5⟩, ⟨"§ 4, stk. 1", "A20250125029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "18", 6⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20250125029 § 18, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "12 a", 3⟩, ⟨"§ 1, stk. 2", "A20260089629", "58", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "160", 1⟩, ⟨"§ 1, stk. 3", "A20260089629", "160", 2⟩, ⟨"§ 1, stk. 4", "A20260089629", "64 b", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20230133505

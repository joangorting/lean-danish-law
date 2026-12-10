import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20180048805
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1", "A20250125029", "29", 1⟩, ⟨"§ 1", "A20250125029", "29", 2⟩, ⟨"§ 4, stk. 1", "A20250125029", "20", 0⟩, ⟨"§ 4, stk. 1", "A20250125029", "22", 0⟩, ⟨"§ 5, stk. 1", "A20250125029", "29", 1⟩, ⟨"§ 5, stk. 1", "A20250125029", "29", 2⟩, ⟨"§ 5, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 5, stk. 2", "A20250125029", "30", 5⟩, ⟨"§ 6, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 6, stk. 1", "A20250125029", "30", 5⟩, ⟨"§ 7, stk. 1", "A20250125029", "29", 1⟩, ⟨"§ 9, stk. 3", "A20250125029", "59", 0⟩, ⟨"§ 10, stk. 1", "A20250125029", "29", 1⟩, ⟨"§ 10, stk. 1", "A20250125029", "29", 2⟩, ⟨"§ 10, stk. 1", "A20250125029", "30", 1⟩, ⟨"§ 10, stk. 2", "A20250125029", "29", 1⟩, ⟨"§ 10, stk. 2", "A20250125029", "29", 2⟩, ⟨"§ 10, stk. 2", "A20250125029", "30", 1⟩, ⟨"§ 10, stk. 3", "A20250125029", "30", 1⟩, ⟨"§ 10, stk. 3", "A20250125029", "29", 1⟩, ⟨"§ 10, stk. 3", "A20250125029", "29", 2⟩, ⟨"§ 10, stk. 4", "A20250125029", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "31", 4⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20260089629", "227", 1⟩, ⟨"§ 2, stk. 3", "A20260089629", "60", 1⟩, ⟨"§ 10, stk. 2", "A20260089629", "213", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20180048805

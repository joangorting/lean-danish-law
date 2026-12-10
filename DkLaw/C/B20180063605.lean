import DkLaw.Basic
import DkLaw.D.A20250125029
import DkLaw.D.A20260089629

namespace DkLaw.C.B20180063605
open DkLaw

def extRefs_A20250125029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250125029", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20250125029", "19", 5⟩, ⟨"Indledning (hjemmel)", "A20250125029", "38", 4⟩]
def expectedExtFaults_A20250125029_0 : List ParaFault := []
theorem ext_verified_A20250125029_0 : checkExtParaRefsTo DkLaw.D.A20250125029.law extRefs_A20250125029_0 = expectedExtFaults_A20250125029_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "74", 2⟩, ⟨"§ 5, stk. 1", "A20260089629", "6", 0⟩, ⟨"§ 5, stk. 8", "A20260089629", "5", 0⟩, ⟨"§ 5, stk. 9", "A20260089629", "5", 0⟩, ⟨"§ 5, stk. 9", "A20260089629", "6", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20180063605

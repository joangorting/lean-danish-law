import DkLaw.Basic
import DkLaw.D.A20240104529
import DkLaw.D.A20250129429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20190107805
open DkLaw

def extRefs_A20240104529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104529", "25", 1⟩, ⟨"§ 3", "A20240104529", "18 f", 1⟩, ⟨"§ 4, stk. 3", "A20240104529", "12", 0⟩, ⟨"§ 10, stk. 1", "A20240104529", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20240104529", "29", 0⟩]
def expectedExtFaults_A20240104529_0 : List ParaFault := []
theorem ext_verified_A20240104529_0 : checkExtParaRefsTo DkLaw.D.A20240104529.law extRefs_A20240104529_0 = expectedExtFaults_A20240104529_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 19", "A20250129429", "71", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 13, stk. 1", "A20260089629", "37", 3⟩, ⟨"§ 13, stk. 3", "A20260089629", "37", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20190107805

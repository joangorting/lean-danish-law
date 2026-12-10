import DkLaw.Basic
import DkLaw.D.A20210006429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250153605
open DkLaw

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 30", "A20210006429", "15 a", 1⟩, ⟨"Indledning (hjemmel)", "A20210006429", "14 a", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "15 a", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20260089629", "60", 0⟩, ⟨"§ 2, stk. 2", "A20260089629", "69", 0⟩, ⟨"§ 2, stk. 2", "A20260089629", "71", 0⟩, ⟨"§ 2, stk. 2", "A20260089629", "63", 0⟩, ⟨"§ 6, stk. 3", "A20260089629", "195", 0⟩, ⟨"§ 6, stk. 3", "A20260089629", "227", 0⟩, ⟨"§ 6, stk. 3", "A20260089629", "229", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250153605

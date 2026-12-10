import DkLaw.Basic
import DkLaw.D.A20210006429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250153405
open DkLaw

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 12", "A20210006429", "9", 0⟩, ⟨"§ 12", "A20210006429", "15 a", 0⟩, ⟨"Indledning (hjemmel)", "A20210006429", "15", 2⟩, ⟨"Indledning (hjemmel)", "A20210006429", "15 a", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20260089629", "195", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250153405

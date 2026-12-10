import DkLaw.Basic
import DkLaw.D.A20210006329
import DkLaw.D.A20210006429
import DkLaw.D.A20260089629

namespace DkLaw.C.B20250180105
open DkLaw

def extRefs_A20210006329_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20210006329", "29", 0⟩]
def expectedExtFaults_A20210006329_0 : List ParaFault := []
theorem ext_verified_A20210006329_0 : checkExtParaRefsTo DkLaw.D.A20210006329.law extRefs_A20210006329_0 = expectedExtFaults_A20210006329_0 := by decide +kernel

def extRefs_A20210006429_0 : List ExtParaRef := [⟨"§ 17", "A20210006429", "5", 0⟩, ⟨"§ 17", "A20210006429", "15", 0⟩]
def expectedExtFaults_A20210006429_0 : List ParaFault := []
theorem ext_verified_A20210006429_0 : checkExtParaRefsTo DkLaw.D.A20210006429.law extRefs_A20210006429_0 = expectedExtFaults_A20210006429_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "238", 1⟩, ⟨"§ 1, stk. 2", "A20260089629", "238", 2⟩, ⟨"§ 1, stk. 3", "A20260089629", "238", 3⟩, ⟨"§ 1, stk. 6", "A20260089629", "251", 1⟩, ⟨"§ 1, stk. 6", "A20260089629", "140", 0⟩, ⟨"§ 1, stk. 7", "A20260089629", "238", 5⟩, ⟨"§ 2, stk. 4", "A20260089629", "140", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "195", 3⟩, ⟨"Indledning (hjemmel)", "A20260089629", "238", 7⟩, ⟨"Indledning (hjemmel)", "A20260089629", "238", 8⟩, ⟨"Indledning (hjemmel)", "A20260089629", "251", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20250180105

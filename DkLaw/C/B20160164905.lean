import DkLaw.Basic
import DkLaw.D.A20260024229
import DkLaw.D.A20260089629

namespace DkLaw.C.B20160164905
open DkLaw

def extRefs_A20260024229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260024229", "2", 0⟩]
def expectedExtFaults_A20260024229_0 : List ParaFault := []
theorem ext_verified_A20260024229_0 : checkExtParaRefsTo DkLaw.D.A20260024229.law extRefs_A20260024229_0 = expectedExtFaults_A20260024229_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260089629", "141 c", 0⟩, ⟨"§ 1, stk. 2", "A20260089629", "141 c", 0⟩, ⟨"§ 2", "A20260089629", "141 c", 0⟩, ⟨"§ 2", "A20260089629", "141 f", 2⟩, ⟨"§ 3, stk. 1", "A20260089629", "141", 0⟩, ⟨"§ 4", "A20260089629", "141 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260089629", "141 g", 0⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20160164905

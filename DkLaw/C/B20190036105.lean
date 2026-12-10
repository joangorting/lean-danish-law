import DkLaw.Basic
import DkLaw.D.A20240028929
import DkLaw.D.A20260089629

namespace DkLaw.C.B20190036105
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20240028929", "22", 0⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20260089629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260089629", "29", 1⟩, ⟨"§ 1, stk. 3", "A20260089629", "29", 1⟩, ⟨"§ 3, stk. 1", "A20260089629", "29", 4⟩, ⟨"§ 3, stk. 3", "A20260089629", "29", 4⟩, ⟨"Indledning (hjemmel)", "A20260089629", "29", 2⟩]
def expectedExtFaults_A20260089629_0 : List ParaFault := []
theorem ext_verified_A20260089629_0 : checkExtParaRefsTo DkLaw.D.A20260089629.law extRefs_A20260089629_0 = expectedExtFaults_A20260089629_0 := by decide +kernel

end DkLaw.C.B20190036105

import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20240028929

namespace DkLaw.C.B20210202005
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20210068629", "3", 2⟩, ⟨"§ 2, stk. 2", "A20210068629", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20210068629", "2 a", 5⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 4, stk. 8", "A20240028929", "3", 9⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

end DkLaw.C.B20210202005

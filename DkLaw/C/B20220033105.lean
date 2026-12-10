import DkLaw.Basic
import DkLaw.D.A20210068629
import DkLaw.D.A20240115029

namespace DkLaw.C.B20220033105
open DkLaw

def extRefs_A20210068629_0 : List ExtParaRef := [⟨"§ 2", "A20210068629", "2", 1⟩, ⟨"§ 2", "A20210068629", "2", 2⟩, ⟨"§ 2", "A20210068629", "10 b", 2⟩, ⟨"§ 2", "A20210068629", "10 a", 2⟩, ⟨"Indledning (hjemmel)", "A20210068629", "10 a", 2⟩, ⟨"Indledning (hjemmel)", "A20210068629", "10 b", 4⟩]
def expectedExtFaults_A20210068629_0 : List ParaFault := []
theorem ext_verified_A20210068629_0 : checkExtParaRefsTo DkLaw.D.A20210068629.law extRefs_A20210068629_0 = expectedExtFaults_A20210068629_0 := by decide +kernel

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 25, stk. 2", "A20240115029", "11 a", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20220033105

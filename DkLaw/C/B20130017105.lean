import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20130017105
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240115029", "8", 2⟩, ⟨"§ 1, stk. 1", "A20240115029", "9", 1⟩, ⟨"§ 1, stk. 1", "A20240115029", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20240115029", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20240115029", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20240115029", "11", 6⟩, ⟨"Indledning (hjemmel)", "A20240115029", "15 b", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20130017105

import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20210049605
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 9, stk. 3", "A20240115029", "16 b", 0⟩, ⟨"§ 9, stk. 3", "A20240115029", "19", 6⟩, ⟨"§ 10, stk. 3", "A20240115029", "12 d", 7⟩, ⟨"§ 10, stk. 4", "A20240115029", "16 b", 0⟩, ⟨"§ 10, stk. 4", "A20240115029", "19", 6⟩, ⟨"§ 13, stk. 4", "A20240115029", "16 b", 0⟩, ⟨"§ 13, stk. 4", "A20240115029", "19", 6⟩, ⟨"Indledning (hjemmel)", "A20240115029", "21", 3⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20210049605

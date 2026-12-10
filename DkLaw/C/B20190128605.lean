import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20190128605
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240115029", "12", 1⟩, ⟨"§ 1, stk. 3", "A20240115029", "12", 1⟩, ⟨"§ 5, stk. 1", "A20240115029", "12", 1⟩, ⟨"§ 5, stk. 1", "A20240115029", "12 h", 3⟩, ⟨"§ 8, stk. 1", "A20240115029", "12", 1⟩, ⟨"§ 8, stk. 2", "A20240115029", "12", 1⟩, ⟨"§ 8, stk. 2", "A20240115029", "7", 0⟩, ⟨"§ 8, stk. 3", "A20240115029", "12", 1⟩, ⟨"§ 8, stk. 3", "A20240115029", "6", 0⟩, ⟨"§ 10, stk. 1", "A20240115029", "7", 1⟩, ⟨"Indledning (hjemmel)", "A20240115029", "7", 6⟩, ⟨"Indledning (hjemmel)", "A20240115029", "12", 4⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20190128605

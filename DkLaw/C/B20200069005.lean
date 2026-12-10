import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20200069005
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240115029", "12 b", 1⟩, ⟨"§ 1, stk. 3", "A20240115029", "12 a", 1⟩, ⟨"§ 1, stk. 3", "A20240115029", "12 a", 2⟩, ⟨"§ 5, stk. 1", "A20240115029", "12 a", 0⟩, ⟨"§ 5, stk. 1", "A20240115029", "12", 1⟩, ⟨"§ 5, stk. 1", "A20240115029", "8", 2⟩, ⟨"§ 5, stk. 1", "A20240115029", "9", 1⟩, ⟨"§ 5, stk. 1", "A20240115029", "11", 2⟩, ⟨"§ 5, stk. 1", "A20240115029", "11", 5⟩, ⟨"§ 5, stk. 2", "A20240115029", "8", 2⟩, ⟨"§ 5, stk. 2", "A20240115029", "9", 1⟩, ⟨"§ 5, stk. 2", "A20240115029", "11", 2⟩, ⟨"§ 5, stk. 2", "A20240115029", "11", 5⟩, ⟨"Indledning (hjemmel)", "A20240115029", "12 b", 3⟩, ⟨"Indledning (hjemmel)", "A20240115029", "15 b", 0⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20200069005

import DkLaw.Basic
import DkLaw.D.A20240115029

namespace DkLaw.C.B20230029205
open DkLaw

def extRefs_A20240115029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240115029", "23 j", 0⟩, ⟨"§ 1, stk. 4", "A20240115029", "23 j", 0⟩, ⟨"Indledning (hjemmel)", "A20240115029", "24 c", 6⟩]
def expectedExtFaults_A20240115029_0 : List ParaFault := []
theorem ext_verified_A20240115029_0 : checkExtParaRefsTo DkLaw.D.A20240115029.law extRefs_A20240115029_0 = expectedExtFaults_A20240115029_0 := by decide +kernel

end DkLaw.C.B20230029205

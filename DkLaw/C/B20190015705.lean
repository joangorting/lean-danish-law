import DkLaw.Basic
import DkLaw.D.A20250113629

namespace DkLaw.C.B20190015705
open DkLaw

def extRefs_A20250113629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 1, stk. 2", "A20250113629", "3", 1⟩, ⟨"§ 15, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 17, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 18", "A20250113629", "3", 3⟩, ⟨"§ 18", "A20250113629", "3", 4⟩, ⟨"§ 19", "A20250113629", "15", 1⟩]
def expectedExtFaults_A20250113629_0 : List ParaFault := []
theorem ext_verified_A20250113629_0 : checkExtParaRefsTo DkLaw.D.A20250113629.law extRefs_A20250113629_0 = expectedExtFaults_A20250113629_0 := by decide +kernel

end DkLaw.C.B20190015705

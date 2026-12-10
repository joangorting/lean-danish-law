import DkLaw.Basic
import DkLaw.D.A20250113629

namespace DkLaw.C.B20200066105
open DkLaw

def extRefs_A20250113629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113629", "14", 2⟩, ⟨"§ 1, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 6, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 9", "A20250113629", "3", 1⟩, ⟨"§ 11, stk. 2", "A20250113629", "3", 1⟩, ⟨"§ 11, stk. 3", "A20250113629", "3", 1⟩, ⟨"§ 11, stk. 5", "A20250113629", "14", 4⟩]
def expectedExtFaults_A20250113629_0 : List ParaFault := []
theorem ext_verified_A20250113629_0 : checkExtParaRefsTo DkLaw.D.A20250113629.law extRefs_A20250113629_0 = expectedExtFaults_A20250113629_0 := by decide +kernel

end DkLaw.C.B20200066105

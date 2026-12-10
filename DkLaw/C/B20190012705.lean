import DkLaw.Basic
import DkLaw.D.A20250113629

namespace DkLaw.C.B20190012705
open DkLaw

def extRefs_A20250113629_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 1, stk. 1", "A20250113629", "14 a", 2⟩, ⟨"§ 1, stk. 2", "A20250113629", "3", 1⟩, ⟨"§ 12", "A20250113629", "14 a", 2⟩, ⟨"§ 15", "A20250113629", "3", 1⟩, ⟨"§ 16", "A20250113629", "3", 1⟩, ⟨"§ 17", "A20250113629", "3", 3⟩, ⟨"§ 17", "A20250113629", "3", 4⟩, ⟨"§ 19, stk. 1", "A20250113629", "3", 1⟩, ⟨"§ 20, stk. 1", "A20250113629", "14 a", 2⟩, ⟨"§ 21, stk. 1", "A20250113629", "14 a", 2⟩]
def expectedExtFaults_A20250113629_0 : List ParaFault := []
theorem ext_verified_A20250113629_0 : checkExtParaRefsTo DkLaw.D.A20250113629.law extRefs_A20250113629_0 = expectedExtFaults_A20250113629_0 := by decide +kernel

end DkLaw.C.B20190012705

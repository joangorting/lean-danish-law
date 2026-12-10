import DkLaw.Basic
import DkLaw.D.A20230027129
import DkLaw.D.A20250128629

namespace DkLaw.C.B20260063305
open DkLaw

def extRefs_A20230027129_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20230027129", "2", 4⟩, ⟨"§ 3, stk. 1", "A20230027129", "12", 0⟩]
def expectedExtFaults_A20230027129_0 : List ParaFault := []
theorem ext_verified_A20230027129_0 : checkExtParaRefsTo DkLaw.D.A20230027129.law extRefs_A20230027129_0 = expectedExtFaults_A20230027129_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 1", "A20250128629", "11 a", 1⟩, ⟨"§ 1", "A20250128629", "11 c", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "46", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "11 b", 0⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 a", 0⟩, ⟨"§ 3, stk. 1", "A20250128629", "47", 2⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 b", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 b", 2⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 c", 1⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 c", 2⟩, ⟨"§ 3, stk. 1", "A20250128629", "28 c", 3⟩, ⟨"§ 4, stk. 3", "A20250128629", "11 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250128629", "11 c", 2⟩, ⟨"Indledning (hjemmel)", "A20250128629", "41 a", 1⟩, ⟨"Indledning (hjemmel)", "A20250128629", "50", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

end DkLaw.C.B20260063305

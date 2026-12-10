import DkLaw.Basic
import DkLaw.D.A20200011529

namespace DkLaw.C.B20250007505
open DkLaw

def extRefs_A20200011529_0 : List ExtParaRef := [⟨"§ 1", "A20200011529", "6", 1⟩, ⟨"§ 1", "A20200011529", "6", 2⟩, ⟨"§ 1", "A20200011529", "6", 3⟩, ⟨"§ 4, stk. 3", "A20200011529", "6", 1⟩, ⟨"§ 4, stk. 3", "A20200011529", "6", 2⟩, ⟨"§ 4, stk. 3", "A20200011529", "6", 3⟩, ⟨"§ 6, stk. 1", "A20200011529", "6", 1⟩, ⟨"§ 6, stk. 1", "A20200011529", "6", 2⟩, ⟨"§ 6, stk. 1", "A20200011529", "6", 3⟩, ⟨"§ 35, stk. 2", "A20200011529", "7", 1⟩, ⟨"§ 39, stk. 1", "A20200011529", "10", 1⟩, ⟨"§ 39, stk. 2", "A20200011529", "20", 0⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 2⟩, ⟨"Indledning (hjemmel)", "A20200011529", "9", 5⟩]
def expectedExtFaults_A20200011529_0 : List ParaFault := []
theorem ext_verified_A20200011529_0 : checkExtParaRefsTo DkLaw.D.A20200011529.law extRefs_A20200011529_0 = expectedExtFaults_A20200011529_0 := by decide +kernel

end DkLaw.C.B20250007505

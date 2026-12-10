import DkLaw.Basic
import DkLaw.D.A20170012629

namespace DkLaw.C.B20250166905
open DkLaw

def extRefs_A20170012629_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20170012629", "19", 1⟩, ⟨"§ 1, stk. 2", "A20170012629", "6", 0⟩, ⟨"§ 1, stk. 2", "A20170012629", "31", 0⟩, ⟨"§ 2", "A20170012629", "2", 1⟩, ⟨"§ 3, stk. 1", "A20170012629", "2", 1⟩, ⟨"§ 4, stk. 1", "A20170012629", "19", 3⟩, ⟨"§ 5, stk. 1", "A20170012629", "19", 3⟩, ⟨"§ 10, stk. 2", "A20170012629", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20170012629", "19", 1⟩, ⟨"Indledning (hjemmel)", "A20170012629", "20", 4⟩, ⟨"Indledning (hjemmel)", "A20170012629", "20", 5⟩, ⟨"Indledning (hjemmel)", "A20170012629", "20", 6⟩, ⟨"Indledning (hjemmel)", "A20170012629", "20", 7⟩, ⟨"Indledning (hjemmel)", "A20170012629", "32", 0⟩]
def expectedExtFaults_A20170012629_0 : List ParaFault := []
theorem ext_verified_A20170012629_0 : checkExtParaRefsTo DkLaw.D.A20170012629.law extRefs_A20170012629_0 = expectedExtFaults_A20170012629_0 := by decide +kernel

end DkLaw.C.B20250166905

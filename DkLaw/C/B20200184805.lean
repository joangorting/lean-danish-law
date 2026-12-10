import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20200184805
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 2", "A20230034629", "4", 1⟩, ⟨"§ 16, stk. 1", "A20230034629", "4", 0⟩, ⟨"§ 16, stk. 1", "A20230034629", "6", 0⟩, ⟨"§ 17", "A20230034629", "4", 1⟩, ⟨"§ 18", "A20230034629", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "4", 4⟩, ⟨"Indledning (hjemmel)", "A20230034629", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "34", 4⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20200184805

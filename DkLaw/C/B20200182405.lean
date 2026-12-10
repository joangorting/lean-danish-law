import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20200182405
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20230034629", "24", 4⟩, ⟨"Indledning (hjemmel)", "A20230034629", "8", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "12", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "14", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "24", 7⟩, ⟨"Indledning (hjemmel)", "A20230034629", "34", 4⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20200182405

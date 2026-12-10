import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20140134205
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230034629", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "34", 4⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20140134205

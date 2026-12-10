import DkLaw.Basic
import DkLaw.D.A20230034629

namespace DkLaw.C.B20140134305
open DkLaw

def extRefs_A20230034629_0 : List ExtParaRef := [⟨"§ 1", "A20230034629", "24", 4⟩, ⟨"§ 10", "A20230034629", "24", 0⟩, ⟨"§ 10", "A20230034629", "2", 0⟩, ⟨"§ 10", "A20230034629", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20230034629", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20230034629", "16", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "23", 3⟩, ⟨"Indledning (hjemmel)", "A20230034629", "24", 7⟩, ⟨"Indledning (hjemmel)", "A20230034629", "26 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "26 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230034629", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "30", 1⟩, ⟨"Indledning (hjemmel)", "A20230034629", "34", 4⟩]
def expectedExtFaults_A20230034629_0 : List ParaFault := []
theorem ext_verified_A20230034629_0 : checkExtParaRefsTo DkLaw.D.A20230034629.law extRefs_A20230034629_0 = expectedExtFaults_A20230034629_0 := by decide +kernel

end DkLaw.C.B20140134305

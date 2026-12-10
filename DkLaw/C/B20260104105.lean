import DkLaw.Basic
import DkLaw.D.A20230105029

namespace DkLaw.C.B20260104105
open DkLaw

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"§ 15", "A20230105029", "24", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "10", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "10", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 3⟩, ⟨"Indledning (hjemmel)", "A20230105029", "25", 1⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

end DkLaw.C.B20260104105

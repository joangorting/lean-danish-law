import DkLaw.Basic
import DkLaw.D.A20230069029

namespace DkLaw.C.B20160094605
open DkLaw

def extRefs_A20230069029_0 : List ExtParaRef := [⟨"§ 1", "A20230069029", "14", 1⟩, ⟨"§ 1", "A20230069029", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20230069029", "16", 1⟩, ⟨"Indledning (hjemmel)", "A20230069029", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20230069029", "16", 5⟩, ⟨"Indledning (hjemmel)", "A20230069029", "61", 2⟩]
def expectedExtFaults_A20230069029_0 : List ParaFault := []
theorem ext_verified_A20230069029_0 : checkExtParaRefsTo DkLaw.D.A20230069029.law extRefs_A20230069029_0 = expectedExtFaults_A20230069029_0 := by decide +kernel

end DkLaw.C.B20160094605

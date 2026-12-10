import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20240153105
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "14", 4⟩, ⟨"Indledning (hjemmel)", "A20200135029", "14", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "33", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20200135029", "38 g", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20240153105

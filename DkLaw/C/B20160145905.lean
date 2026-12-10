import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20160145905
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 4, stk. 4", "A20200135029", "45", 7⟩, ⟨"§ 25", "A20200135029", "50", 1⟩, ⟨"§ 25", "A20200135029", "51", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45", 5⟩, ⟨"Indledning (hjemmel)", "A20200135029", "45 a", 3⟩, ⟨"Indledning (hjemmel)", "A20200135029", "48", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20160145905

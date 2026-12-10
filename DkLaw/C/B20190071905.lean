import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20190071905
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "45", 5⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20190071905

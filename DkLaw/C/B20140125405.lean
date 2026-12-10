import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20140125405
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "92 a", 1⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20140125405

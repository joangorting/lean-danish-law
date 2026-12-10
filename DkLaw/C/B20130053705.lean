import DkLaw.Basic
import DkLaw.D.A20200135029

namespace DkLaw.C.B20130053705
open DkLaw

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200135029", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20200135029", "93", 2⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

end DkLaw.C.B20130053705

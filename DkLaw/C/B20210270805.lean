import DkLaw.Basic
import DkLaw.D.A20170039029

namespace DkLaw.C.B20210270805
open DkLaw

def extRefs_A20170039029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170039029", "9 a", 4⟩]
def expectedExtFaults_A20170039029_0 : List ParaFault := []
theorem ext_verified_A20170039029_0 : checkExtParaRefsTo DkLaw.D.A20170039029.law extRefs_A20170039029_0 = expectedExtFaults_A20170039029_0 := by decide +kernel

end DkLaw.C.B20210270805

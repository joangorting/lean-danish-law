import DkLaw.Basic
import DkLaw.D.A20170051029

namespace DkLaw.C.B20240050405
open DkLaw

def extRefs_A20170051029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170051029", "31", 3⟩]
def expectedExtFaults_A20170051029_0 : List ParaFault := []
theorem ext_verified_A20170051029_0 : checkExtParaRefsTo DkLaw.D.A20170051029.law extRefs_A20170051029_0 = expectedExtFaults_A20170051029_0 := by decide +kernel

end DkLaw.C.B20240050405

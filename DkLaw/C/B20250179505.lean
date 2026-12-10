import DkLaw.Basic
import DkLaw.D.A20150156630

namespace DkLaw.C.B20250179505
open DkLaw

def extRefs_A20150156630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150156630", "2", 0⟩]
def expectedExtFaults_A20150156630_0 : List ParaFault := []
theorem ext_verified_A20150156630_0 : checkExtParaRefsTo DkLaw.D.A20150156630.law extRefs_A20150156630_0 = expectedExtFaults_A20150156630_0 := by decide +kernel

end DkLaw.C.B20250179505

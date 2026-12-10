import DkLaw.Basic
import DkLaw.D.A20110087929

namespace DkLaw.C.B20250018905
open DkLaw

def extRefs_A20110087929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20110087929", "2", 0⟩]
def expectedExtFaults_A20110087929_0 : List ParaFault := []
theorem ext_verified_A20110087929_0 : checkExtParaRefsTo DkLaw.D.A20110087929.law extRefs_A20110087929_0 = expectedExtFaults_A20110087929_0 := by decide +kernel

end DkLaw.C.B20250018905

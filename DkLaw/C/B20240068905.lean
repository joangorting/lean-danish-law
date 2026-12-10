import DkLaw.Basic
import DkLaw.D.A20260011929

namespace DkLaw.C.B20240068905
open DkLaw

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "6", 4⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20240068905

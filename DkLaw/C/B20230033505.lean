import DkLaw.Basic
import DkLaw.D.A20260011929

namespace DkLaw.C.B20230033505
open DkLaw

def extRefs_A20260011929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260011929", "45", 0⟩, ⟨"Indledning (hjemmel)", "A20260011929", "51", 0⟩]
def expectedExtFaults_A20260011929_0 : List ParaFault := []
theorem ext_verified_A20260011929_0 : checkExtParaRefsTo DkLaw.D.A20260011929.law extRefs_A20260011929_0 = expectedExtFaults_A20260011929_0 := by decide +kernel

end DkLaw.C.B20230033505

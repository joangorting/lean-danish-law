import DkLaw.Basic
import DkLaw.D.A20230071930

namespace DkLaw.C.B20230089405
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "89", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

end DkLaw.C.B20230089405

import DkLaw.Basic
import DkLaw.D.A20240033529

namespace DkLaw.C.B20160152405
open DkLaw

def extRefs_A20240033529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240033529", "64 b", 2⟩, ⟨"Indledning (hjemmel)", "A20240033529", "70", 1⟩]
def expectedExtFaults_A20240033529_0 : List ParaFault := []
theorem ext_verified_A20240033529_0 : checkExtParaRefsTo DkLaw.D.A20240033529.law extRefs_A20240033529_0 = expectedExtFaults_A20240033529_0 := by decide +kernel

end DkLaw.C.B20160152405

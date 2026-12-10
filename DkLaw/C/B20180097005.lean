import DkLaw.Basic
import DkLaw.D.A20180069330

namespace DkLaw.C.B20180097005
open DkLaw

def extRefs_A20180069330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20180069330", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20180069330", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20180069330", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20180069330", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20180069330", "5", 3⟩]
def expectedExtFaults_A20180069330_0 : List ParaFault := []
theorem ext_verified_A20180069330_0 : checkExtParaRefsTo DkLaw.D.A20180069330.law extRefs_A20180069330_0 = expectedExtFaults_A20180069330_0 := by decide +kernel

end DkLaw.C.B20180097005

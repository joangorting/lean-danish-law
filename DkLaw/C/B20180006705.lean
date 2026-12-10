import DkLaw.Basic
import DkLaw.D.A20160061630

namespace DkLaw.C.B20180006705
open DkLaw

def extRefs_A20160061630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20160061630", "3", 3⟩, ⟨"Indledning (hjemmel)", "A20160061630", "3", 4⟩, ⟨"Indledning (hjemmel)", "A20160061630", "9", 0⟩, ⟨"Indledning (hjemmel)", "A20160061630", "19", 9⟩]
def expectedExtFaults_A20160061630_0 : List ParaFault := []
theorem ext_verified_A20160061630_0 : checkExtParaRefsTo DkLaw.D.A20160061630.law extRefs_A20160061630_0 = expectedExtFaults_A20160061630_0 := by decide +kernel

end DkLaw.C.B20180006705

import DkLaw.Basic
import DkLaw.D.A20190016630

namespace DkLaw.C.B20200122505
open DkLaw

def extRefs_A20190016630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190016630", "2", 0⟩, ⟨"Indledning (hjemmel)", "A20190016630", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20190016630", "7", 2⟩]
def expectedExtFaults_A20190016630_0 : List ParaFault := []
theorem ext_verified_A20190016630_0 : checkExtParaRefsTo DkLaw.D.A20190016630.law extRefs_A20190016630_0 = expectedExtFaults_A20190016630_0 := by decide +kernel

end DkLaw.C.B20200122505

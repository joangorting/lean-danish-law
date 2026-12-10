import DkLaw.Basic
import DkLaw.D.A20130060330

namespace DkLaw.C.B20130158805
open DkLaw

def extRefs_A20130060330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130060330", "2", 6⟩]
def expectedExtFaults_A20130060330_0 : List ParaFault := []
theorem ext_verified_A20130060330_0 : checkExtParaRefsTo DkLaw.D.A20130060330.law extRefs_A20130060330_0 = expectedExtFaults_A20130060330_0 := by decide +kernel

end DkLaw.C.B20130158805

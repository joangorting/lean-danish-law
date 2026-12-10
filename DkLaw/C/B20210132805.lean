import DkLaw.Basic
import DkLaw.D.A20140057929

namespace DkLaw.C.B20210132805
open DkLaw

def extRefs_A20140057929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140057929", "5 a", 3⟩]
def expectedExtFaults_A20140057929_0 : List ParaFault := []
theorem ext_verified_A20140057929_0 : checkExtParaRefsTo DkLaw.D.A20140057929.law extRefs_A20140057929_0 = expectedExtFaults_A20140057929_0 := by decide +kernel

end DkLaw.C.B20210132805

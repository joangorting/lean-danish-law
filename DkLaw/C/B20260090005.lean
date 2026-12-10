import DkLaw.Basic
import DkLaw.D.A20190051529

namespace DkLaw.C.B20260090005
open DkLaw

def extRefs_A20190051529_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20190051529", "2 a", 3⟩]
def expectedExtFaults_A20190051529_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20190051529 § 2 a", "missing_para"⟩]
theorem ext_verified_A20190051529_0 : checkExtParaRefsTo DkLaw.D.A20190051529.law extRefs_A20190051529_0 = expectedExtFaults_A20190051529_0 := by decide +kernel

end DkLaw.C.B20260090005

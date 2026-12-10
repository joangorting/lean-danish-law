import DkLaw.Basic
import DkLaw.D.A20060156330

namespace DkLaw.C.B20150048205
open DkLaw

def extRefs_A20060156330_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060156330", "9 a", 1⟩]
def expectedExtFaults_A20060156330_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20060156330 § 9 a", "missing_para"⟩]
theorem ext_verified_A20060156330_0 : checkExtParaRefsTo DkLaw.D.A20060156330.law extRefs_A20060156330_0 = expectedExtFaults_A20060156330_0 := by decide +kernel

end DkLaw.C.B20150048205

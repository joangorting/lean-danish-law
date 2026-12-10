import DkLaw.Basic
import DkLaw.D.A20200218630

namespace DkLaw.C.B20250115405
open DkLaw

def extRefs_A20200218630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200218630", "4", 2⟩]
def expectedExtFaults_A20200218630_0 : List ParaFault := []
theorem ext_verified_A20200218630_0 : checkExtParaRefsTo DkLaw.D.A20200218630.law extRefs_A20200218630_0 = expectedExtFaults_A20200218630_0 := by decide +kernel

end DkLaw.C.B20250115405

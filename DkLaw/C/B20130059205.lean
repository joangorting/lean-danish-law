import DkLaw.Basic
import DkLaw.D.A20130045730

namespace DkLaw.C.B20130059205
open DkLaw

def extRefs_A20130045730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20130045730", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20130045730", "4", 3⟩]
def expectedExtFaults_A20130045730_0 : List ParaFault := []
theorem ext_verified_A20130045730_0 : checkExtParaRefsTo DkLaw.D.A20130045730.law extRefs_A20130045730_0 = expectedExtFaults_A20130045730_0 := by decide +kernel

end DkLaw.C.B20130059205

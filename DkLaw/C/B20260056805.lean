import DkLaw.Basic
import DkLaw.D.A20250046830

namespace DkLaw.C.B20260056805
open DkLaw

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250046830", "12", 2⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

end DkLaw.C.B20260056805

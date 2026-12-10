import DkLaw.Basic
import DkLaw.D.A20240032830

namespace DkLaw.C.B20260035205
open DkLaw

def extRefs_A20240032830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032830", "2", 1⟩]
def expectedExtFaults_A20240032830_0 : List ParaFault := []
theorem ext_verified_A20240032830_0 : checkExtParaRefsTo DkLaw.D.A20240032830.law extRefs_A20240032830_0 = expectedExtFaults_A20240032830_0 := by decide +kernel

end DkLaw.C.B20260035205

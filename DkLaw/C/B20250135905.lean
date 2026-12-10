import DkLaw.Basic
import DkLaw.D.A20150064830

namespace DkLaw.C.B20250135905
open DkLaw

def extRefs_A20150064830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20150064830", "2", 0⟩]
def expectedExtFaults_A20150064830_0 : List ParaFault := []
theorem ext_verified_A20150064830_0 : checkExtParaRefsTo DkLaw.D.A20150064830.law extRefs_A20150064830_0 = expectedExtFaults_A20150064830_0 := by decide +kernel

end DkLaw.C.B20250135905

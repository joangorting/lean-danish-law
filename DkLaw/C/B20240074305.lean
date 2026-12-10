import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20260084229

namespace DkLaw.C.B20240074305
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240114929", "13 e", 0⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 3", "A20260084229", "24", 0⟩, ⟨"§ 3", "A20260084229", "24 a", 0⟩, ⟨"§ 3", "A20260084229", "26 a", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

end DkLaw.C.B20240074305

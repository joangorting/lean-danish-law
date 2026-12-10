import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.B20250127505

namespace DkLaw.C.B20240076805
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240114929", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "5", 3⟩, ⟨"Indledning (hjemmel)", "A20240114929", "64 a", 1⟩, ⟨"Indledning (hjemmel)", "A20240114929", "64 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240114929", "65 b", 5⟩, ⟨"Indledning (hjemmel)", "A20240114929", "84", 2⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := []
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_B20250127505_0 : List ExtParaRef := [⟨"§ 6, stk. 6", "B20250127505", "9", 0⟩]
def expectedExtFaults_B20250127505_0 : List ParaFault := []
theorem ext_verified_B20250127505_0 : checkExtParaRefsTo DkLaw.D.B20250127505.law extRefs_B20250127505_0 = expectedExtFaults_B20250127505_0 := by decide +kernel

end DkLaw.C.B20240076805

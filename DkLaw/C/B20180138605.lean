import DkLaw.Basic
import DkLaw.D.A20250154129

namespace DkLaw.C.B20180138605
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154129", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20250154129", "12", 1⟩, ⟨"Indledning (hjemmel)", "A20250154129", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20250154129", "16", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "33 f", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "36", 0⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

end DkLaw.C.B20180138605

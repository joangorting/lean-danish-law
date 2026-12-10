import DkLaw.Basic
import DkLaw.D.A20250025830
import DkLaw.D.A20250043430

namespace DkLaw.C.B20250062005
open DkLaw

def extRefs_A20250025830_0 : List ExtParaRef := [⟨"§ 5", "A20250025830", "2", 0⟩, ⟨"§ 11", "A20250025830", "2", 0⟩]
def expectedExtFaults_A20250025830_0 : List ParaFault := []
theorem ext_verified_A20250025830_0 : checkExtParaRefsTo DkLaw.D.A20250025830.law extRefs_A20250025830_0 = expectedExtFaults_A20250025830_0 := by decide +kernel

def extRefs_A20250043430_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250043430", "20", 1⟩, ⟨"Indledning (hjemmel)", "A20250043430", "20", 2⟩, ⟨"Indledning (hjemmel)", "A20250043430", "31", 0⟩]
def expectedExtFaults_A20250043430_0 : List ParaFault := []
theorem ext_verified_A20250043430_0 : checkExtParaRefsTo DkLaw.D.A20250043430.law extRefs_A20250043430_0 = expectedExtFaults_A20250043430_0 := by decide +kernel

end DkLaw.C.B20250062005

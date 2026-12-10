import DkLaw.Basic
import DkLaw.D.A20240032830
import DkLaw.D.B20240162805

namespace DkLaw.C.B20240162905
open DkLaw

def extRefs_A20240032830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240032830", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20240032830", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20240032830", "9", 2⟩]
def expectedExtFaults_A20240032830_0 : List ParaFault := []
theorem ext_verified_A20240032830_0 : checkExtParaRefsTo DkLaw.D.A20240032830.law extRefs_A20240032830_0 = expectedExtFaults_A20240032830_0 := by decide +kernel

def extRefs_B20240162805_0 : List ExtParaRef := [⟨"§ 3", "B20240162805", "6", 1⟩, ⟨"§ 5", "B20240162805", "6", 1⟩]
def expectedExtFaults_B20240162805_0 : List ParaFault := []
theorem ext_verified_B20240162805_0 : checkExtParaRefsTo DkLaw.D.B20240162805.law extRefs_B20240162805_0 = expectedExtFaults_B20240162805_0 := by decide +kernel

end DkLaw.C.B20240162905

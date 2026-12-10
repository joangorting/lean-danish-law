import DkLaw.Basic
import DkLaw.D.A20140045929
import DkLaw.D.A20250128629
import DkLaw.D.B20250034805

namespace DkLaw.C.B20260106205
open DkLaw

def extRefs_A20140045929_0 : List ExtParaRef := [⟨"§ 4", "A20140045929", "3", 0⟩]
def expectedExtFaults_A20140045929_0 : List ParaFault := []
theorem ext_verified_A20140045929_0 : checkExtParaRefsTo DkLaw.D.A20140045929.law extRefs_A20140045929_0 = expectedExtFaults_A20140045929_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 3", "A20250128629", "38", 4⟩, ⟨"§ 3", "A20250128629", "11 c", 0⟩, ⟨"§ 3", "A20250128629", "41", 0⟩, ⟨"§ 3", "A20250128629", "42 a", 3⟩, ⟨"§ 3", "A20250128629", "10 c", 0⟩, ⟨"§ 3", "A20250128629", "10 b", 0⟩, ⟨"§ 3", "A20250128629", "36 a", 0⟩, ⟨"§ 3", "A20250128629", "40", 0⟩, ⟨"§ 3", "A20250128629", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20250128629", "44", 3⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_B20250034805_0 : List ExtParaRef := [⟨"§ 3", "B20250034805", "13", 0⟩]
def expectedExtFaults_B20250034805_0 : List ParaFault := []
theorem ext_verified_B20250034805_0 : checkExtParaRefsTo DkLaw.D.B20250034805.law extRefs_B20250034805_0 = expectedExtFaults_B20250034805_0 := by decide +kernel

end DkLaw.C.B20260106205

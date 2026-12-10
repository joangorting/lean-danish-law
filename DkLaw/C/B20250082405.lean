import DkLaw.Basic
import DkLaw.D.A20240103629
import DkLaw.D.A20250046830
import DkLaw.D.A20250129829

namespace DkLaw.C.B20250082405
open DkLaw

def extRefs_A20240103629_0 : List ExtParaRef := [⟨"§ 5", "A20240103629", "20", 0⟩]
def expectedExtFaults_A20240103629_0 : List ParaFault := []
theorem ext_verified_A20240103629_0 : checkExtParaRefsTo DkLaw.D.A20240103629.law extRefs_A20240103629_0 = expectedExtFaults_A20240103629_0 := by decide +kernel

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250046830", "5", 1⟩, ⟨"§ 6, stk. 1", "A20250046830", "13", 1⟩, ⟨"§ 17", "A20250046830", "2", 5⟩, ⟨"§ 19, stk. 1", "A20250046830", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20250046830", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20250046830", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20250046830", "6", 6⟩, ⟨"Indledning (hjemmel)", "A20250046830", "12", 1⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 2", "A20250129829", "47 a", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20250082405

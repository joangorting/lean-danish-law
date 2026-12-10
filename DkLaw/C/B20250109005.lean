import DkLaw.Basic
import DkLaw.D.A20250046830
import DkLaw.D.A20260042829
import DkLaw.D.A20260046529

namespace DkLaw.C.B20250109005
open DkLaw

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"§ 25, stk. 1", "A20250046830", "17", 0⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

def extRefs_A20260042829_0 : List ExtParaRef := [⟨"§ 1", "A20260042829", "1 b", 0⟩, ⟨"§ 1", "A20260042829", "5", 2⟩, ⟨"§ 1", "A20260042829", "5", 1⟩, ⟨"§ 2", "A20260042829", "1", 2⟩, ⟨"§ 2", "A20260042829", "1", 1⟩, ⟨"§ 3, stk. 1", "A20260042829", "1 b", 1⟩, ⟨"§ 14, stk. 2", "A20260042829", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20260042829", "1 b", 2⟩, ⟨"Indledning (hjemmel)", "A20260042829", "1 b", 3⟩, ⟨"Indledning (hjemmel)", "A20260042829", "4 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "6", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "8 d", 0⟩, ⟨"Indledning (hjemmel)", "A20260042829", "9", 2⟩]
def expectedExtFaults_A20260042829_0 : List ParaFault := []
theorem ext_verified_A20260042829_0 : checkExtParaRefsTo DkLaw.D.A20260042829.law extRefs_A20260042829_0 = expectedExtFaults_A20260042829_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 2", "A20260046529", "2", 1⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

end DkLaw.C.B20250109005

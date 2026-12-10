import DkLaw.Basic
import DkLaw.D.A20250046830
import DkLaw.D.A20250128629
import DkLaw.D.A20260046529
import DkLaw.D.A20260084229
import DkLaw.D.B20250139305

namespace DkLaw.C.B20250109105
open DkLaw

def extRefs_A20250046830_0 : List ExtParaRef := [⟨"§ 30, stk. 1", "A20250046830", "17", 0⟩]
def expectedExtFaults_A20250046830_0 : List ParaFault := []
theorem ext_verified_A20250046830_0 : checkExtParaRefsTo DkLaw.D.A20250046830.law extRefs_A20250046830_0 = expectedExtFaults_A20250046830_0 := by decide +kernel

def extRefs_A20250128629_0 : List ExtParaRef := [⟨"§ 2", "A20250128629", "6", 1⟩]
def expectedExtFaults_A20250128629_0 : List ParaFault := []
theorem ext_verified_A20250128629_0 : checkExtParaRefsTo DkLaw.D.A20250128629.law extRefs_A20250128629_0 = expectedExtFaults_A20250128629_0 := by decide +kernel

def extRefs_A20260046529_0 : List ExtParaRef := [⟨"§ 1", "A20260046529", "3", 0⟩, ⟨"§ 1", "A20260046529", "4", 0⟩, ⟨"§ 1", "A20260046529", "9", 0⟩, ⟨"§ 1", "A20260046529", "23 p", 0⟩, ⟨"§ 2", "A20260046529", "2", 1⟩, ⟨"§ 2", "A20260046529", "2", 3⟩, ⟨"§ 3, stk. 2", "A20260046529", "8", 0⟩, ⟨"§ 6", "A20260046529", "1", 0⟩, ⟨"§ 23, stk. 1", "A20260046529", "9", 3⟩, ⟨"§ 23, stk. 1", "A20260046529", "7", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2", 6⟩, ⟨"Indledning (hjemmel)", "A20260046529", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20260046529", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "9", 1⟩, ⟨"Indledning (hjemmel)", "A20260046529", "15", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "23 p", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "26 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260046529", "34", 2⟩]
def expectedExtFaults_A20260046529_0 : List ParaFault := []
theorem ext_verified_A20260046529_0 : checkExtParaRefsTo DkLaw.D.A20260046529.law extRefs_A20260046529_0 = expectedExtFaults_A20260046529_0 := by decide +kernel

def extRefs_A20260084229_0 : List ExtParaRef := [⟨"§ 19, stk. 1", "A20260084229", "50 b", 0⟩, ⟨"§ 20", "A20260084229", "50 b", 0⟩]
def expectedExtFaults_A20260084229_0 : List ParaFault := []
theorem ext_verified_A20260084229_0 : checkExtParaRefsTo DkLaw.D.A20260084229.law extRefs_A20260084229_0 = expectedExtFaults_A20260084229_0 := by decide +kernel

def extRefs_B20250139305_0 : List ExtParaRef := [⟨"§ 2", "B20250139305", "37", 0⟩]
def expectedExtFaults_B20250139305_0 : List ParaFault := []
theorem ext_verified_B20250139305_0 : checkExtParaRefsTo DkLaw.D.B20250139305.law extRefs_B20250139305_0 = expectedExtFaults_B20250139305_0 := by decide +kernel

end DkLaw.C.B20250109105

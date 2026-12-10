import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329

namespace DkLaw.C.B20240079205
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20240114929", "54", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"§ 5, stk. 1", "A20240114929 § 54", "repealed_para"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1", "A20250026529", "10", 0⟩, ⟨"§ 2, stk. 1", "A20250026529", "11", 1⟩, ⟨"§ 4, stk. 1", "A20250026529", "11 a", 3⟩, ⟨"§ 4, stk. 1", "A20250026529", "11 a", 4⟩, ⟨"§ 6, stk. 1", "A20250026529", "10", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20250026529", "10", 11⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "30", 2⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 5, stk. 1", "A20250124329", "3 a", 1⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

end DkLaw.C.B20240079205

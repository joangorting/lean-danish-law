import DkLaw.Basic
import DkLaw.D.A20240114929
import DkLaw.D.A20250026529
import DkLaw.D.A20250124329

namespace DkLaw.C.B20240079105
open DkLaw

def extRefs_A20240114929_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20240114929", "54", 1⟩]
def expectedExtFaults_A20240114929_0 : List ParaFault := [⟨"§ 6, stk. 1", "A20240114929 § 54", "repealed_para"⟩]
theorem ext_verified_A20240114929_0 : checkExtParaRefsTo DkLaw.D.A20240114929.law extRefs_A20240114929_0 = expectedExtFaults_A20240114929_0 := by decide +kernel

def extRefs_A20250026529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250026529", "19", 5⟩, ⟨"§ 1, stk. 1", "A20250026529", "19", 6⟩, ⟨"§ 1, stk. 1", "A20250026529", "19", 7⟩, ⟨"§ 1, stk. 1", "A20250026529", "19", 8⟩, ⟨"§ 1, stk. 1", "A20250026529", "22 a", 2⟩, ⟨"§ 1, stk. 2", "A20250026529", "2", 1⟩, ⟨"§ 2, stk. 1", "A20250026529", "19", 5⟩, ⟨"§ 5, stk. 1", "A20250026529", "19", 7⟩, ⟨"§ 5, stk. 1", "A20250026529", "19", 8⟩, ⟨"§ 6, stk. 1", "A20250026529", "19", 7⟩, ⟨"§ 6, stk. 1", "A20250026529", "19", 8⟩, ⟨"§ 7, stk. 1", "A20250026529", "19", 8⟩, ⟨"§ 7, stk. 1", "A20250026529", "22 a", 2⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250026529", "11 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "19", 10⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22", 0⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22 a", 4⟩, ⟨"Indledning (hjemmel)", "A20250026529", "22 c", 1⟩, ⟨"Indledning (hjemmel)", "A20250026529", "30", 2⟩]
def expectedExtFaults_A20250026529_0 : List ParaFault := []
theorem ext_verified_A20250026529_0 : checkExtParaRefsTo DkLaw.D.A20250026529.law extRefs_A20250026529_0 = expectedExtFaults_A20250026529_0 := by decide +kernel

def extRefs_A20250124329_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250124329", "3 a", 1⟩]
def expectedExtFaults_A20250124329_0 : List ParaFault := []
theorem ext_verified_A20250124329_0 : checkExtParaRefsTo DkLaw.D.A20250124329.law extRefs_A20250124329_0 = expectedExtFaults_A20250124329_0 := by decide +kernel

end DkLaw.C.B20240079105

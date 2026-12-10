import DkLaw.Basic
import DkLaw.D.A20240043529
import DkLaw.D.A20240105029
import DkLaw.D.A20260011829

namespace DkLaw.C.B20250093105
open DkLaw

def extRefs_A20240043529_0 : List ExtParaRef := [⟨"§ 7", "A20240043529", "133", 1⟩, ⟨"§ 7", "A20240043529", "133", 4⟩, ⟨"§ 7", "A20240043529", "133", 5⟩, ⟨"§ 7", "A20240043529", "133", 6⟩, ⟨"§ 8, stk. 1", "A20240043529", "27", 0⟩, ⟨"§ 12, stk. 1", "A20240043529", "49", 7⟩, ⟨"§ 12, stk. 1", "A20240043529", "72", 1⟩, ⟨"§ 12, stk. 1", "A20240043529", "76", 3⟩, ⟨"Indledning (hjemmel)", "A20240043529", "25", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "27", 3⟩, ⟨"Indledning (hjemmel)", "A20240043529", "47", 0⟩, ⟨"Indledning (hjemmel)", "A20240043529", "122", 1⟩, ⟨"Indledning (hjemmel)", "A20240043529", "137", 4⟩]
def expectedExtFaults_A20240043529_0 : List ParaFault := []
theorem ext_verified_A20240043529_0 : checkExtParaRefsTo DkLaw.D.A20240043529.law extRefs_A20240043529_0 = expectedExtFaults_A20240043529_0 := by decide +kernel

def extRefs_A20240105029_0 : List ExtParaRef := [⟨"§ 12, stk. 2", "A20240105029", "99 a", 2⟩, ⟨"§ 13", "A20240105029", "99 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240105029", "99 a", 0⟩]
def expectedExtFaults_A20240105029_0 : List ParaFault := []
theorem ext_verified_A20240105029_0 : checkExtParaRefsTo DkLaw.D.A20240105029.law extRefs_A20240105029_0 = expectedExtFaults_A20240105029_0 := by decide +kernel

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 2", "A20260011829", "95", 0⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

end DkLaw.C.B20250093105

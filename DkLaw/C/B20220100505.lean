import DkLaw.Basic
import DkLaw.D.A20220150729
import DkLaw.D.A20230039529
import DkLaw.D.A20230101029

namespace DkLaw.C.B20220100505
open DkLaw

def extRefs_A20220150729_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "A20220150729", "4", 0⟩, ⟨"§ 4, stk. 2", "A20220150729", "4", 1⟩, ⟨"§ 4, stk. 3", "A20220150729", "4", 1⟩, ⟨"§ 5, stk. 3", "A20220150729", "4", 1⟩, ⟨"§ 10, stk. 2", "A20220150729", "4", 1⟩, ⟨"Indledning (hjemmel)", "A20220150729", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20220150729", "3", 2⟩, ⟨"Indledning (hjemmel)", "A20220150729", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20220150729", "4", 3⟩, ⟨"Indledning (hjemmel)", "A20220150729", "12", 6⟩, ⟨"Indledning (hjemmel)", "A20220150729", "12", 7⟩, ⟨"Indledning (hjemmel)", "A20220150729", "12 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220150729", "12 a", 3⟩, ⟨"Indledning (hjemmel)", "A20220150729", "12 a", 4⟩, ⟨"Indledning (hjemmel)", "A20220150729", "13", 3⟩, ⟨"Indledning (hjemmel)", "A20220150729", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20220150729", "16", 4⟩, ⟨"Indledning (hjemmel)", "A20220150729", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20220150729", "18", 3⟩]
def expectedExtFaults_A20220150729_0 : List ParaFault := []
theorem ext_verified_A20220150729_0 : checkExtParaRefsTo DkLaw.D.A20220150729.law extRefs_A20220150729_0 = expectedExtFaults_A20220150729_0 := by decide +kernel

def extRefs_A20230039529_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20230039529", "2 b", 2⟩, ⟨"§ 1, stk. 1", "A20230039529", "2 b", 1⟩]
def expectedExtFaults_A20230039529_0 : List ParaFault := []
theorem ext_verified_A20230039529_0 : checkExtParaRefsTo DkLaw.D.A20230039529.law extRefs_A20230039529_0 = expectedExtFaults_A20230039529_0 := by decide +kernel

def extRefs_A20230101029_0 : List ExtParaRef := [⟨"§ 2, stk. 2", "A20230101029", "24", 5⟩, ⟨"§ 2, stk. 2", "A20230101029", "24", 6⟩, ⟨"§ 3, stk. 2", "A20230101029", "24", 5⟩, ⟨"§ 3, stk. 2", "A20230101029", "24", 6⟩]
def expectedExtFaults_A20230101029_0 : List ParaFault := []
theorem ext_verified_A20230101029_0 : checkExtParaRefsTo DkLaw.D.A20230101029.law extRefs_A20230101029_0 = expectedExtFaults_A20230101029_0 := by decide +kernel

end DkLaw.C.B20220100505

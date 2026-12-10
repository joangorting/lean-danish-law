import DkLaw.Basic
import DkLaw.D.A20230151029
import DkLaw.D.A20250122829
import DkLaw.D.A20260094029
import DkLaw.D.B20210228905

namespace DkLaw.C.B20210237205
open DkLaw

def extRefs_A20230151029_0 : List ExtParaRef := [⟨"§ 24, stk. 4", "A20230151029", "89", 1⟩, ⟨"§ 24, stk. 5", "A20230151029", "89", 9⟩, ⟨"§ 24, stk. 5", "A20230151029", "89 a", 5⟩, ⟨"§ 24, stk. 5", "A20230151029", "2", 9⟩, ⟨"§ 24, stk. 6", "A20230151029", "89", 10⟩, ⟨"§ 24, stk. 6", "A20230151029", "3", 0⟩]
def expectedExtFaults_A20230151029_0 : List ParaFault := [⟨"§ 24, stk. 5", "A20230151029 § 2, stk. 9", "stk_out_of_range"⟩]
theorem ext_verified_A20230151029_0 : checkExtParaRefsTo DkLaw.D.A20230151029.law extRefs_A20230151029_0 = expectedExtFaults_A20230151029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20250122829", "4 a", 0⟩, ⟨"§ 2, stk. 1", "A20250122829", "35 a", 1⟩, ⟨"§ 2, stk. 1", "A20250122829", "35 g", 1⟩, ⟨"§ 2, stk. 8", "A20250122829", "35 a", 3⟩, ⟨"§ 2, stk. 8", "A20250122829", "35 a", 6⟩, ⟨"§ 2, stk. 9", "A20250122829", "35 a", 7⟩, ⟨"§ 3, stk. 1", "A20250122829", "35 c", 1⟩, ⟨"§ 3, stk. 5", "A20250122829", "35 c", 3⟩, ⟨"§ 3, stk. 6", "A20250122829", "35 c", 4⟩, ⟨"§ 5, stk. 1", "A20250122829", "35 b", 4⟩, ⟨"§ 5, stk. 3", "A20250122829", "35 b", 4⟩, ⟨"§ 6", "A20250122829", "4 a", 3⟩, ⟨"§ 7, stk. 3", "A20250122829", "33 a", 0⟩, ⟨"§ 7, stk. 4", "A20250122829", "35 a", 5⟩, ⟨"§ 7, stk. 4", "A20250122829", "35 a", 4⟩, ⟨"§ 8, stk. 3", "A20250122829", "6", 1⟩, ⟨"§ 10, stk. 1", "A20250122829", "35 e", 1⟩, ⟨"§ 10, stk. 2", "A20250122829", "8", 1⟩, ⟨"§ 11, stk. 1", "A20250122829", "35 h", 3⟩, ⟨"§ 12, stk. 1", "A20250122829", "7", 1⟩, ⟨"§ 12, stk. 1", "A20250122829", "35 h", 4⟩, ⟨"§ 14, stk. 1", "A20250122829", "35 d", 1⟩, ⟨"§ 14, stk. 1", "A20250122829", "35 d", 4⟩, ⟨"§ 14, stk. 2", "A20250122829", "35 a", 6⟩, ⟨"§ 14, stk. 2", "A20250122829", "35 a", 7⟩, ⟨"§ 17", "A20250122829", "10", 4⟩, ⟨"§ 18, stk. 2", "A20250122829", "35 h", 1⟩, ⟨"§ 18, stk. 3", "A20250122829", "6", 1⟩, ⟨"§ 18, stk. 3", "A20250122829", "35 h", 1⟩, ⟨"§ 19, stk. 1", "A20250122829", "47", 0⟩, ⟨"§ 19, stk. 1", "A20250122829", "47", 3⟩, ⟨"§ 19, stk. 2", "A20250122829", "47", 2⟩, ⟨"§ 19, stk. 6", "A20250122829", "52", 3⟩, ⟨"§ 19, stk. 6", "A20250122829", "52", 4⟩, ⟨"§ 20, stk. 2", "A20250122829", "48", 2⟩, ⟨"§ 20, stk. 3", "A20250122829", "35 a", 5⟩, ⟨"§ 24, stk. 3", "A20250122829", "33", 1⟩, ⟨"§ 24, stk. 3", "A20250122829", "33", 3⟩, ⟨"§ 24, stk. 3", "A20250122829", "33", 4⟩, ⟨"§ 24, stk. 3", "A20250122829", "33 b", 0⟩, ⟨"Indledning (hjemmel)", "A20250122829", "4 a", 5⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 2⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 3⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35 c", 6⟩, ⟨"Indledning (hjemmel)", "A20250122829", "64", 0⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

def extRefs_A20260094029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260094029", "17", 3⟩]
def expectedExtFaults_A20260094029_0 : List ParaFault := []
theorem ext_verified_A20260094029_0 : checkExtParaRefsTo DkLaw.D.A20260094029.law extRefs_A20260094029_0 = expectedExtFaults_A20260094029_0 := by decide +kernel

def extRefs_B20210228905_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "B20210228905", "14", 0⟩]
def expectedExtFaults_B20210228905_0 : List ParaFault := []
theorem ext_verified_B20210228905_0 : checkExtParaRefsTo DkLaw.D.B20210228905.law extRefs_B20210228905_0 = expectedExtFaults_B20210228905_0 := by decide +kernel

end DkLaw.C.B20210237205

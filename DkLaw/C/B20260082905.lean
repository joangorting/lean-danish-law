import DkLaw.Basic
import DkLaw.D.A20240039129
import DkLaw.D.A20240100829
import DkLaw.D.A20260073029
import DkLaw.D.A20260095329
import DkLaw.D.B20250135405

namespace DkLaw.C.B20260082905
open DkLaw

def extRefs_A20240039129_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240039129", "4 b", 1⟩, ⟨"§ 16, stk. 4", "A20240039129", "4 b", 1⟩, ⟨"§ 16, stk. 4", "A20240039129", "5", 2⟩, ⟨"§ 16, stk. 4", "A20240039129", "5", 3⟩, ⟨"§ 16, stk. 4", "A20240039129", "5", 5⟩]
def expectedExtFaults_A20240039129_0 : List ParaFault := [⟨"§ 16, stk. 4", "A20240039129 § 5, stk. 3", "stk_out_of_range"⟩, ⟨"§ 16, stk. 4", "A20240039129 § 5, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20240039129_0 : checkExtParaRefsTo DkLaw.D.A20240039129.law extRefs_A20240039129_0 = expectedExtFaults_A20240039129_0 := by decide +kernel

def extRefs_A20240100829_0 : List ExtParaRef := [⟨"§ 1, stk. 6", "A20240100829", "2", 5⟩]
def expectedExtFaults_A20240100829_0 : List ParaFault := []
theorem ext_verified_A20240100829_0 : checkExtParaRefsTo DkLaw.D.A20240100829.law extRefs_A20240100829_0 = expectedExtFaults_A20240100829_0 := by decide +kernel

def extRefs_A20260073029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 3, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 4, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 11, stk. 3", "A20260073029", "3", 3⟩, ⟨"§ 11, stk. 4", "A20260073029", "3", 3⟩, ⟨"§ 11, stk. 9", "A20260073029", "3", 3⟩, ⟨"§ 11, stk. 10", "A20260073029", "3", 3⟩, ⟨"§ 12, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 13, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 14, stk. 2", "A20260073029", "3", 3⟩, ⟨"§ 14, stk. 4", "A20260073029", "3", 3⟩]
def expectedExtFaults_A20260073029_0 : List ParaFault := []
theorem ext_verified_A20260073029_0 : checkExtParaRefsTo DkLaw.D.A20260073029.law extRefs_A20260073029_0 = expectedExtFaults_A20260073029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 1, stk. 2", "A20260095329", "9 i", 1⟩, ⟨"§ 1, stk. 3", "A20260095329", "9 i", 2⟩, ⟨"§ 1, stk. 4", "A20260095329", "9 i", 3⟩, ⟨"§ 1, stk. 5", "A20260095329", "9 i", 4⟩, ⟨"§ 1, stk. 6", "A20260095329", "9 i", 5⟩, ⟨"§ 1, stk. 7", "A20260095329", "9 i", 6⟩, ⟨"§ 1, stk. 7", "A20260095329", "9 a", 2⟩, ⟨"§ 1, stk. 8", "A20260095329", "9 i", 7⟩, ⟨"§ 1, stk. 8", "A20260095329", "9 a", 2⟩, ⟨"§ 1, stk. 8", "A20260095329", "9 i", 6⟩, ⟨"§ 2", "A20260095329", "9 i", 1⟩, ⟨"§ 3, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 3, stk. 2", "A20260095329", "9 i", 1⟩, ⟨"§ 4, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 4, stk. 2", "A20260095329", "9 i", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 18⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 3⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 6⟩, ⟨"§ 5, stk. 1", "A20260095329", "9 i", 7⟩, ⟨"§ 5, stk. 2", "A20260095329", "9 i", 18⟩, ⟨"§ 5, stk. 2", "A20260095329", "9 i", 1⟩, ⟨"§ 5, stk. 3", "A20260095329", "9 i", 18⟩, ⟨"§ 5, stk. 3", "A20260095329", "9 i", 2⟩, ⟨"§ 5, stk. 4", "A20260095329", "9 i", 18⟩, ⟨"§ 5, stk. 4", "A20260095329", "9 i", 4⟩, ⟨"§ 5, stk. 4", "A20260095329", "9 i", 5⟩, ⟨"§ 5, stk. 5", "A20260095329", "9 i", 18⟩, ⟨"§ 6, stk. 3", "A20260095329", "9 i", 4⟩, ⟨"§ 6, stk. 4", "A20260095329", "9 i", 4⟩, ⟨"§ 9, stk. 1", "A20260095329", "19", 1⟩, ⟨"§ 10, stk. 1", "A20260095329", "9 n", 1⟩, ⟨"§ 10, stk. 1", "A20260095329", "9 i", 2⟩, ⟨"§ 10, stk. 1", "A20260095329", "9 i", 4⟩, ⟨"§ 10, stk. 1", "A20260095329", "9 i", 5⟩, ⟨"§ 10, stk. 2", "A20260095329", "9 n", 1⟩, ⟨"§ 11, stk. 13", "A20260095329", "9 i", 4⟩, ⟨"§ 11, stk. 18", "A20260095329", "9 i", 18⟩, ⟨"§ 11, stk. 18", "A20260095329", "9 i", 6⟩, ⟨"§ 11, stk. 18", "A20260095329", "9 i", 7⟩, ⟨"§ 11, stk. 21", "A20260095329", "9", 0⟩, ⟨"§ 15", "A20260095329", "9 n", 0⟩, ⟨"§ 15", "A20260095329", "9 i", 2⟩, ⟨"§ 15", "A20260095329", "9 i", 4⟩, ⟨"§ 15", "A20260095329", "9 i", 5⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 i", 1⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 i", 2⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 i", 7⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 i", 18⟩, ⟨"§ 16, stk. 1", "A20260095329", "9 a", 3⟩, ⟨"§ 16, stk. 2", "A20260095329", "9 i", 3⟩, ⟨"§ 16, stk. 6", "A20260095329", "9 i", 1⟩, ⟨"§ 17, stk. 3", "A20260095329", "9 i", 1⟩, ⟨"§ 17, stk. 4", "A20260095329", "9 n", 1⟩, ⟨"§ 17, stk. 5", "A20260095329", "9 n", 1⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 i", 14⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 i", 19⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 n", 5⟩, ⟨"Indledning (hjemmel)", "A20260095329", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20260095329", "15", 2⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

def extRefs_B20250135405_0 : List ExtParaRef := [⟨"§ 15", "B20250135405", "16", 23⟩]
def expectedExtFaults_B20250135405_0 : List ParaFault := []
theorem ext_verified_B20250135405_0 : checkExtParaRefsTo DkLaw.D.B20250135405.law extRefs_B20250135405_0 = expectedExtFaults_B20250135405_0 := by decide +kernel

end DkLaw.C.B20260082905

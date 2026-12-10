import DkLaw.Basic
import DkLaw.D.A20260036629
import DkLaw.D.A20260044029
import DkLaw.D.A20260062429
import DkLaw.D.B20250087105

namespace DkLaw.C.B20250087005
open DkLaw

def extRefs_A20260036629_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20260036629", "11 h", 0⟩, ⟨"§ 9, stk. 4", "A20260036629", "11 j", 0⟩, ⟨"§ 10, stk. 2", "A20260036629", "11 h", 1⟩, ⟨"§ 10, stk. 2", "A20260036629", "11 h", 2⟩, ⟨"§ 11", "A20260036629", "11 k", 0⟩, ⟨"§ 12", "A20260036629", "11 h", 2⟩, ⟨"§ 14, stk. 2", "A20260036629", "11 h", 2⟩, ⟨"§ 14, stk. 2", "A20260036629", "11 j", 0⟩, ⟨"§ 15", "A20260036629", "11 j", 0⟩, ⟨"§ 17, stk. 3", "A20260036629", "11 k", 0⟩, ⟨"§ 29", "A20260036629", "33 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260036629", "11 g", 4⟩, ⟨"Indledning (hjemmel)", "A20260036629", "11 h", 2⟩]
def expectedExtFaults_A20260036629_0 : List ParaFault := []
theorem ext_verified_A20260036629_0 : checkExtParaRefsTo DkLaw.D.A20260036629.law extRefs_A20260036629_0 = expectedExtFaults_A20260036629_0 := by decide +kernel

def extRefs_A20260044029_0 : List ExtParaRef := [⟨"§ 29", "A20260044029", "15 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260044029", "34 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260044029", "34 d", 3⟩]
def expectedExtFaults_A20260044029_0 : List ParaFault := []
theorem ext_verified_A20260044029_0 : checkExtParaRefsTo DkLaw.D.A20260044029.law extRefs_A20260044029_0 = expectedExtFaults_A20260044029_0 := by decide +kernel

def extRefs_A20260062429_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20260062429", "61", 1⟩, ⟨"§ 3, stk. 1", "A20260062429", "61", 2⟩, ⟨"§ 3, stk. 1", "A20260062429", "63", 0⟩, ⟨"§ 3, stk. 1", "A20260062429", "69", 1⟩, ⟨"§ 13, stk. 1", "A20260062429", "61", 1⟩, ⟨"§ 13, stk. 1", "A20260062429", "61", 2⟩, ⟨"§ 13, stk. 1", "A20260062429", "63", 3⟩, ⟨"§ 13, stk. 1", "A20260062429", "69", 1⟩, ⟨"§ 13, stk. 1", "A20260062429", "63", 1⟩, ⟨"§ 13, stk. 1", "A20260062429", "63", 2⟩, ⟨"§ 16, stk. 3", "A20260062429", "11", 1⟩, ⟨"§ 16, stk. 3", "A20260062429", "12", 1⟩, ⟨"§ 16, stk. 3", "A20260062429", "12", 3⟩, ⟨"§ 17, stk. 3", "A20260062429", "14", 0⟩, ⟨"§ 18, stk. 1", "A20260062429", "7", 1⟩, ⟨"§ 18, stk. 1", "A20260062429", "9", 1⟩, ⟨"§ 19, stk. 2", "A20260062429", "7", 1⟩, ⟨"§ 19, stk. 2", "A20260062429", "9", 1⟩, ⟨"§ 19, stk. 2", "A20260062429", "10", 1⟩, ⟨"§ 20", "A20260062429", "7", 0⟩, ⟨"§ 20", "A20260062429", "9", 0⟩, ⟨"§ 20", "A20260062429", "10", 0⟩, ⟨"§ 25, stk. 1", "A20260062429", "11", 1⟩, ⟨"§ 25, stk. 1", "A20260062429", "12", 1⟩, ⟨"§ 25, stk. 2", "A20260062429", "11", 1⟩, ⟨"§ 27, stk. 5", "A20260062429", "7", 0⟩, ⟨"§ 27, stk. 5", "A20260062429", "11", 0⟩, ⟨"§ 28", "A20260062429", "11", 1⟩, ⟨"Indledning (hjemmel)", "A20260062429", "7", 2⟩, ⟨"Indledning (hjemmel)", "A20260062429", "8", 2⟩, ⟨"Indledning (hjemmel)", "A20260062429", "9", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "10", 3⟩, ⟨"Indledning (hjemmel)", "A20260062429", "11", 2⟩, ⟨"Indledning (hjemmel)", "A20260062429", "12", 4⟩, ⟨"Indledning (hjemmel)", "A20260062429", "12", 5⟩, ⟨"Indledning (hjemmel)", "A20260062429", "72", 2⟩]
def expectedExtFaults_A20260062429_0 : List ParaFault := []
theorem ext_verified_A20260062429_0 : checkExtParaRefsTo DkLaw.D.A20260062429.law extRefs_A20260062429_0 = expectedExtFaults_A20260062429_0 := by decide +kernel

def extRefs_B20250087105_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "B20250087105", "13", 0⟩, ⟨"§ 13, stk. 1", "B20250087105", "13", 0⟩]
def expectedExtFaults_B20250087105_0 : List ParaFault := []
theorem ext_verified_B20250087105_0 : checkExtParaRefsTo DkLaw.D.B20250087105.law extRefs_B20250087105_0 = expectedExtFaults_B20250087105_0 := by decide +kernel

end DkLaw.C.B20250087005

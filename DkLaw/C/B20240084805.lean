import DkLaw.Basic
import DkLaw.D.A20240046029
import DkLaw.D.A20240104029
import DkLaw.D.A20250122829

namespace DkLaw.C.B20240084805
open DkLaw

def extRefs_A20240046029_0 : List ExtParaRef := [⟨"§ 2", "A20240046029", "49 a", 3⟩]
def expectedExtFaults_A20240046029_0 : List ParaFault := []
theorem ext_verified_A20240046029_0 : checkExtParaRefsTo DkLaw.D.A20240046029.law extRefs_A20240046029_0 = expectedExtFaults_A20240046029_0 := by decide +kernel

def extRefs_A20240104029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20240104029", "2", 0⟩, ⟨"§ 1, stk. 3", "A20240104029", "9", 0⟩, ⟨"§ 1, stk. 4", "A20240104029", "2", 6⟩, ⟨"§ 3, stk. 2", "A20240104029", "2", 0⟩, ⟨"§ 4", "A20240104029", "8", 1⟩, ⟨"§ 5", "A20240104029", "11", 0⟩, ⟨"§ 6, stk. 1", "A20240104029", "4", 3⟩, ⟨"§ 6, stk. 1", "A20240104029", "4", 4⟩, ⟨"§ 6, stk. 1", "A20240104029", "11", 9⟩, ⟨"§ 6, stk. 1", "A20240104029", "19 a", 1⟩, ⟨"§ 6, stk. 1", "A20240104029", "19 b", 0⟩, ⟨"§ 6, stk. 1", "A20240104029", "2", 0⟩, ⟨"§ 7", "A20240104029", "17", 2⟩, ⟨"§ 7", "A20240104029", "17", 3⟩, ⟨"§ 7", "A20240104029", "17", 5⟩, ⟨"§ 7", "A20240104029", "18", 0⟩, ⟨"Indledning (hjemmel)", "A20240104029", "2", 8⟩, ⟨"Indledning (hjemmel)", "A20240104029", "2", 9⟩, ⟨"Indledning (hjemmel)", "A20240104029", "8", 5⟩, ⟨"Indledning (hjemmel)", "A20240104029", "9", 4⟩, ⟨"Indledning (hjemmel)", "A20240104029", "17", 3⟩, ⟨"Indledning (hjemmel)", "A20240104029", "17", 4⟩]
def expectedExtFaults_A20240104029_0 : List ParaFault := []
theorem ext_verified_A20240104029_0 : checkExtParaRefsTo DkLaw.D.A20240104029.law extRefs_A20240104029_0 = expectedExtFaults_A20240104029_0 := by decide +kernel

def extRefs_A20250122829_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250122829", "35", 1⟩, ⟨"Indledning (hjemmel)", "A20250122829", "35", 4⟩]
def expectedExtFaults_A20250122829_0 : List ParaFault := []
theorem ext_verified_A20250122829_0 : checkExtParaRefsTo DkLaw.D.A20250122829.law extRefs_A20250122829_0 = expectedExtFaults_A20250122829_0 := by decide +kernel

end DkLaw.C.B20240084805

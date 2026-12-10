import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20250033129

namespace DkLaw.C.B20240044605
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20130068029", "4 a", 5⟩, ⟨"§ 4, stk. 2", "A20130068029", "4 a", 1⟩, ⟨"§ 4, stk. 3", "A20130068029", "4 a", 4⟩, ⟨"§ 5, stk. 1", "A20130068029", "4 a", 2⟩, ⟨"§ 12, stk. 1", "A20130068029", "4 a", 4⟩, ⟨"§ 12, stk. 3", "A20130068029", "4 a", 4⟩, ⟨"§ 13, stk. 1", "A20130068029", "4 a", 4⟩, ⟨"§ 13, stk. 3", "A20130068029", "4 a", 4⟩, ⟨"§ 16, stk. 2", "A20130068029", "4 a", 4⟩, ⟨"Indledning (hjemmel)", "A20130068029", "4 a", 7⟩, ⟨"Indledning (hjemmel)", "A20130068029", "4 a", 8⟩, ⟨"Indledning (hjemmel)", "A20130068029", "8", 3⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := []
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20250033129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250033129", "5", 0⟩, ⟨"§ 9", "A20250033129", "50", 0⟩, ⟨"§ 16, stk. 3", "A20250033129", "85", 0⟩]
def expectedExtFaults_A20250033129_0 : List ParaFault := []
theorem ext_verified_A20250033129_0 : checkExtParaRefsTo DkLaw.D.A20250033129.law extRefs_A20250033129_0 = expectedExtFaults_A20250033129_0 := by decide +kernel

end DkLaw.C.B20240044605

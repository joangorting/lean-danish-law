import DkLaw.Basic
import DkLaw.D.A20130068029
import DkLaw.D.A20250129829

namespace DkLaw.C.B20240113805
open DkLaw

def extRefs_A20130068029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20130068029", "9 a", 1⟩, ⟨"§ 1, stk. 1", "A20130068029", "4", 2⟩, ⟨"§ 1, stk. 2", "A20130068029", "14", 0⟩, ⟨"§ 4, stk. 1", "A20130068029", "9 a", 1⟩, ⟨"§ 4, stk. 1", "A20130068029", "9 a", 2⟩, ⟨"Indledning (hjemmel)", "A20130068029", "13", 1⟩]
def expectedExtFaults_A20130068029_0 : List ParaFault := []
theorem ext_verified_A20130068029_0 : checkExtParaRefsTo DkLaw.D.A20130068029.law extRefs_A20130068029_0 = expectedExtFaults_A20130068029_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6, stk. 4", "A20250129829", "188", 1⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

end DkLaw.C.B20240113805

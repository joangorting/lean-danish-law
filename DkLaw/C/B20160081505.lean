import DkLaw.Basic
import DkLaw.D.A20060049830
import DkLaw.D.A20210128429
import DkLaw.D.A20250150029

namespace DkLaw.C.B20160081505
open DkLaw

def extRefs_A20060049830_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20060049830", "4", 1⟩]
def expectedExtFaults_A20060049830_0 : List ParaFault := []
theorem ext_verified_A20060049830_0 : checkExtParaRefsTo DkLaw.D.A20060049830.law extRefs_A20060049830_0 = expectedExtFaults_A20060049830_0 := by decide +kernel

def extRefs_A20210128429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20210128429", "5", 0⟩, ⟨"§ 1, stk. 2", "A20210128429", "5", 0⟩]
def expectedExtFaults_A20210128429_0 : List ParaFault := []
theorem ext_verified_A20210128429_0 : checkExtParaRefsTo DkLaw.D.A20210128429.law extRefs_A20210128429_0 = expectedExtFaults_A20210128429_0 := by decide +kernel

def extRefs_A20250150029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250150029", "33", 0⟩, ⟨"§ 1, stk. 1", "A20250150029", "33 a", 0⟩]
def expectedExtFaults_A20250150029_0 : List ParaFault := []
theorem ext_verified_A20250150029_0 : checkExtParaRefsTo DkLaw.D.A20250150029.law extRefs_A20250150029_0 = expectedExtFaults_A20250150029_0 := by decide +kernel

end DkLaw.C.B20160081505

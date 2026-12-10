import DkLaw.Basic
import DkLaw.D.A20240025429
import DkLaw.D.A20240028029
import DkLaw.D.B20200112205

namespace DkLaw.C.B20260011205
open DkLaw

def extRefs_A20240025429_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240025429", "55", 0⟩]
def expectedExtFaults_A20240025429_0 : List ParaFault := []
theorem ext_verified_A20240025429_0 : checkExtParaRefsTo DkLaw.D.A20240025429.law extRefs_A20240025429_0 = expectedExtFaults_A20240025429_0 := by decide +kernel

def extRefs_A20240028029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20240028029", "155", 1⟩, ⟨"§ 2, stk. 2", "A20240028029", "6", 0⟩, ⟨"§ 2, stk. 3", "A20240028029", "91", 1⟩, ⟨"§ 2, stk. 4", "A20240028029", "91", 2⟩, ⟨"§ 2, stk. 5", "A20240028029", "30", 0⟩, ⟨"§ 3, stk. 1", "A20240028029", "96", 0⟩, ⟨"§ 3, stk. 2", "A20240028029", "6", 0⟩, ⟨"§ 3, stk. 3", "A20240028029", "96", 1⟩, ⟨"Indledning (hjemmel)", "A20240028029", "192", 0⟩]
def expectedExtFaults_A20240028029_0 : List ParaFault := []
theorem ext_verified_A20240028029_0 : checkExtParaRefsTo DkLaw.D.A20240028029.law extRefs_A20240028029_0 = expectedExtFaults_A20240028029_0 := by decide +kernel

def extRefs_B20200112205_0 : List ExtParaRef := [⟨"§ 3, stk. 3", "B20200112205", "1", 2⟩]
def expectedExtFaults_B20200112205_0 : List ParaFault := []
theorem ext_verified_B20200112205_0 : checkExtParaRefsTo DkLaw.D.B20200112205.law extRefs_B20200112205_0 = expectedExtFaults_B20200112205_0 := by decide +kernel

end DkLaw.C.B20260011205

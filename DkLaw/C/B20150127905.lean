import DkLaw.Basic
import DkLaw.D.A20260044129
import DkLaw.D.A20260087029

namespace DkLaw.C.B20150127905
open DkLaw

def extRefs_A20260044129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260044129", "3", 2⟩, ⟨"§ 2, stk. 1", "A20260044129", "7", 1⟩, ⟨"§ 4", "A20260044129", "8", 4⟩, ⟨"Indledning (hjemmel)", "A20260044129", "3", 5⟩, ⟨"Indledning (hjemmel)", "A20260044129", "7", 5⟩, ⟨"Indledning (hjemmel)", "A20260044129", "9", 0⟩]
def expectedExtFaults_A20260044129_0 : List ParaFault := []
theorem ext_verified_A20260044129_0 : checkExtParaRefsTo DkLaw.D.A20260044129.law extRefs_A20260044129_0 = expectedExtFaults_A20260044129_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "33", 3⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 e", 3⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 c", 2⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 c", 3⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 c", 5⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 c", 6⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 c", 4⟩, ⟨"§ 1, stk. 2", "A20260087029", "19 f", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20150127905

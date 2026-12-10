import DkLaw.Basic
import DkLaw.D.A20260079329
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260058729
open DkLaw

def extRefs_A20260079329_0 : List ExtParaRef := [⟨"§ 9, stk. 4", "A20260079329", "16", 1⟩]
def expectedExtFaults_A20260079329_0 : List ParaFault := []
theorem ext_verified_A20260079329_0 : checkExtParaRefsTo DkLaw.D.A20260079329.law extRefs_A20260079329_0 = expectedExtFaults_A20260079329_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 3, stk. 4", "A20260087029", "38", 0⟩, ⟨"§ 7, stk. 2", "A20260087029", "3", 2⟩, ⟨"§ 7, stk. 2", "A20260087029", "12", 2⟩, ⟨"§ 7, stk. 2", "A20260087029", "3 a", 0⟩, ⟨"§ 7, stk. 2", "A20260087029", "5", 5⟩, ⟨"§ 7, stk. 2", "A20260087029", "23", 1⟩, ⟨"§ 7, stk. 4", "A20260087029", "5", 6⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 1⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 2⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 3⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 4⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 5⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 6⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 7⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 8⟩, ⟨"§ 8, stk. 3", "A20260087029", "14", 9⟩, ⟨"§ 9, stk. 3", "A20260087029", "50 a", 0⟩, ⟨"§ 9, stk. 7", "A20260087029", "50", 5⟩, ⟨"§ 9, stk. 7", "A20260087029", "50", 6⟩, ⟨"§ 9, stk. 7", "A20260087029", "50", 7⟩, ⟨"§ 9, stk. 7", "A20260087029", "50", 8⟩, ⟨"§ 9, stk. 7", "A20260087029", "50", 9⟩, ⟨"§ 12, stk. 2", "A20260087029", "42", 0⟩, ⟨"§ 12, stk. 2", "A20260087029", "44", 0⟩, ⟨"§ 17", "A20260087029", "40 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260058729

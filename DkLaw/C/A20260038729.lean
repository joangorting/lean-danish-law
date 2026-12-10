import DkLaw.Basic
import DkLaw.D.A20240028929
import DkLaw.D.A20260087029

namespace DkLaw.C.A20260038729
open DkLaw

def extRefs_A20240028929_0 : List ExtParaRef := [⟨"§ 15 d, stk. 3", "A20240028929", "10", 0⟩]
def expectedExtFaults_A20240028929_0 : List ParaFault := []
theorem ext_verified_A20240028929_0 : checkExtParaRefsTo DkLaw.D.A20240028929.law extRefs_A20240028929_0 = expectedExtFaults_A20240028929_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 2", "A20260087029", "7", 1⟩, ⟨"§ 2 d, stk. 1", "A20260087029", "13 b", 0⟩, ⟨"§ 10 b, stk. 2", "A20260087029", "9", 4⟩, ⟨"§ 10 b, stk. 2", "A20260087029", "33", 4⟩, ⟨"§ 10 b, stk. 2", "A20260087029", "33", 5⟩, ⟨"§ 10 b, stk. 2", "A20260087029", "33", 2⟩, ⟨"§ 10 c, stk. 2", "A20260087029", "9", 4⟩, ⟨"§ 10 c, stk. 2", "A20260087029", "33", 4⟩, ⟨"§ 10 c, stk. 2", "A20260087029", "33", 5⟩, ⟨"§ 10 c, stk. 2", "A20260087029", "33", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.A20260038729

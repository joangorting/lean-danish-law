import DkLaw.Basic
import DkLaw.D.A20260038129
import DkLaw.D.A20260087029

namespace DkLaw.C.B20140125105
open DkLaw

def extRefs_A20260038129_0 : List ExtParaRef := [⟨"§ 8, stk. 2", "A20260038129", "18", 1⟩, ⟨"§ 8, stk. 3", "A20260038129", "4", 1⟩]
def expectedExtFaults_A20260038129_0 : List ParaFault := []
theorem ext_verified_A20260038129_0 : checkExtParaRefsTo DkLaw.D.A20260038129.law extRefs_A20260038129_0 = expectedExtFaults_A20260038129_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1", "A20260087029", "19 j", 0⟩, ⟨"§ 1", "A20260087029", "19 e", 1⟩, ⟨"§ 2, stk. 1", "A20260087029", "19 e", 1⟩, ⟨"§ 2, stk. 1", "A20260087029", "19 j", 0⟩, ⟨"§ 2, stk. 2", "A20260087029", "19 e", 2⟩, ⟨"§ 2, stk. 3", "A20260087029", "26", 0⟩, ⟨"§ 4", "A20260087029", "19 b", 1⟩, ⟨"§ 4", "A20260087029", "19 b", 2⟩, ⟨"§ 4", "A20260087029", "19 j", 0⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 c", 2⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 e", 4⟩, ⟨"§ 5, stk. 1", "A20260087029", "19 c", 4⟩, ⟨"§ 5, stk. 4", "A20260087029", "19 f", 0⟩, ⟨"§ 5, stk. 6", "A20260087029", "19 h", 4⟩, ⟨"§ 7, stk. 1", "A20260087029", "19 b", 0⟩, ⟨"§ 7, stk. 1", "A20260087029", "19 d", 0⟩, ⟨"§ 7, stk. 1", "A20260087029", "19 j", 0⟩, ⟨"§ 7, stk. 2", "A20260087029", "19 j", 5⟩, ⟨"§ 7, stk. 3", "A20260087029", "19 j", 0⟩, ⟨"§ 8, stk. 1", "A20260087029", "19 e", 1⟩, ⟨"§ 8, stk. 5", "A20260087029", "26", 0⟩, ⟨"§ 8, stk. 7", "A20260087029", "19 a", 0⟩, ⟨"§ 8, stk. 7", "A20260087029", "19 d", 0⟩, ⟨"§ 9, stk. 2", "A20260087029", "19 e", 1⟩, ⟨"Indledning (hjemmel)", "A20260087029", "19 j", 7⟩, ⟨"Indledning (hjemmel)", "A20260087029", "22", 10⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20140125105

import DkLaw.Basic
import DkLaw.D.A20260068029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20240053305
open DkLaw

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20260068029", "9 a", 4⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 a", 6⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 a", 8⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 a", 12⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 c", 2⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 c", 4⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 c", 5⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 c", 6⟩, ⟨"§ 7, stk. 1", "A20260068029", "9 c", 12⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260087029", "49", 1⟩, ⟨"§ 2, stk. 1", "A20260087029", "36", 6⟩, ⟨"§ 2, stk. 2", "A20260087029", "3", 2⟩, ⟨"§ 2, stk. 2", "A20260087029", "20", 2⟩, ⟨"§ 3, stk. 1", "A20260087029", "36", 7⟩, ⟨"§ 3, stk. 2", "A20260087029", "3", 2⟩, ⟨"§ 3, stk. 2", "A20260087029", "20", 2⟩, ⟨"§ 4, stk. 2", "A20260087029", "12", 3⟩, ⟨"§ 5, stk. 1", "A20260087029", "36", 6⟩, ⟨"§ 5, stk. 1", "A20260087029", "36", 7⟩, ⟨"§ 6", "A20260087029", "50", 2⟩, ⟨"§ 9, stk. 1", "A20260087029", "23", 2⟩, ⟨"Indledning (hjemmel)", "A20260087029", "49", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20240053305

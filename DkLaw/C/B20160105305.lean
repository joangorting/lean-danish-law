import DkLaw.Basic
import DkLaw.D.A20260070029
import DkLaw.D.A20260087029

namespace DkLaw.C.B20160105305
open DkLaw

def extRefs_A20260070029_0 : List ExtParaRef := [⟨"§ 4, stk. 7", "A20260070029", "36 g", 1⟩]
def expectedExtFaults_A20260070029_0 : List ParaFault := []
theorem ext_verified_A20260070029_0 : checkExtParaRefsTo DkLaw.D.A20260070029.law extRefs_A20260070029_0 = expectedExtFaults_A20260070029_0 := by decide +kernel

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260087029", "14 b", 2⟩, ⟨"§ 4, stk. 2", "A20260087029", "25 a", 0⟩, ⟨"§ 4, stk. 8", "A20260087029", "14 b", 1⟩, ⟨"§ 5, stk. 1", "A20260087029", "5", 5⟩, ⟨"Indledning (hjemmel)", "A20260087029", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "5", 7⟩, ⟨"Indledning (hjemmel)", "A20260087029", "30 a", 0⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20160105305

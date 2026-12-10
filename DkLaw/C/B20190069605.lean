import DkLaw.Basic
import DkLaw.D.A20260087029

namespace DkLaw.C.B20190069605
open DkLaw

def extRefs_A20260087029_0 : List ExtParaRef := [⟨"§ 7", "A20260087029", "11 a", 1⟩, ⟨"§ 8, stk. 1", "A20260087029", "5", 6⟩, ⟨"§ 8, stk. 2", "A20260087029", "5", 6⟩, ⟨"§ 9, stk. 2", "A20260087029", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "5", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "11 a", 6⟩, ⟨"Indledning (hjemmel)", "A20260087029", "56", 2⟩]
def expectedExtFaults_A20260087029_0 : List ParaFault := []
theorem ext_verified_A20260087029_0 : checkExtParaRefsTo DkLaw.D.A20260087029.law extRefs_A20260087029_0 = expectedExtFaults_A20260087029_0 := by decide +kernel

end DkLaw.C.B20190069605

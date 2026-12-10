import DkLaw.Basic
import DkLaw.D.A20260064129
import DkLaw.D.A20260097029

namespace DkLaw.C.B20260077405
open DkLaw

def extRefs_A20260064129_0 : List ExtParaRef := [⟨"§ 1, stk. 3", "A20260064129", "100", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "95", 0⟩, ⟨"§ 1, stk. 3", "A20260064129", "96", 0⟩, ⟨"§ 1, stk. 4", "A20260064129", "100", 0⟩, ⟨"§ 6, stk. 1", "A20260064129", "100", 2⟩, ⟨"§ 6, stk. 2", "A20260064129", "100", 2⟩, ⟨"§ 7", "A20260064129", "100", 2⟩, ⟨"§ 8, stk. 1", "A20260064129", "100", 2⟩, ⟨"§ 8, stk. 2", "A20260064129", "100", 2⟩, ⟨"§ 11, stk. 1", "A20260064129", "100", 0⟩, ⟨"§ 11, stk. 2", "A20260064129", "100", 0⟩, ⟨"Indledning (hjemmel)", "A20260064129", "100", 3⟩]
def expectedExtFaults_A20260064129_0 : List ParaFault := []
theorem ext_verified_A20260064129_0 : checkExtParaRefsTo DkLaw.D.A20260064129.law extRefs_A20260064129_0 = expectedExtFaults_A20260064129_0 := by decide +kernel

def extRefs_A20260097029_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260097029", "1 a", 0⟩]
def expectedExtFaults_A20260097029_0 : List ParaFault := []
theorem ext_verified_A20260097029_0 : checkExtParaRefsTo DkLaw.D.A20260097029.law extRefs_A20260097029_0 = expectedExtFaults_A20260097029_0 := by decide +kernel

end DkLaw.C.B20260077405

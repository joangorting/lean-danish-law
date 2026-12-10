import DkLaw.Basic
import DkLaw.D.A20260064229
import DkLaw.D.A20260068029

namespace DkLaw.C.B20230148705
open DkLaw

def extRefs_A20260064229_0 : List ExtParaRef := [⟨"§ 1", "A20260064229", "124", 1⟩, ⟨"§ 1", "A20260064229", "20", 0⟩, ⟨"§ 2, stk. 2", "A20260064229", "22", 0⟩, ⟨"§ 2, stk. 3", "A20260064229", "32", 1⟩, ⟨"§ 3, stk. 1", "A20260064229", "22", 0⟩, ⟨"§ 8", "A20260064229", "125", 0⟩, ⟨"§ 8", "A20260064229", "20", 0⟩, ⟨"§ 8", "A20260064229", "124", 0⟩, ⟨"Indledning (hjemmel)", "A20260064229", "124", 2⟩]
def expectedExtFaults_A20260064229_0 : List ParaFault := []
theorem ext_verified_A20260064229_0 : checkExtParaRefsTo DkLaw.D.A20260064229.law extRefs_A20260064229_0 = expectedExtFaults_A20260064229_0 := by decide +kernel

def extRefs_A20260068029_0 : List ExtParaRef := [⟨"§ 1", "A20260068029", "9 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260068029", "84", 1⟩]
def expectedExtFaults_A20260068029_0 : List ParaFault := []
theorem ext_verified_A20260068029_0 : checkExtParaRefsTo DkLaw.D.A20260068029.law extRefs_A20260068029_0 = expectedExtFaults_A20260068029_0 := by decide +kernel

end DkLaw.C.B20230148705

import DkLaw.Basic
import DkLaw.D.A20240023029
import DkLaw.D.A20260095329

namespace DkLaw.C.B20220096905
open DkLaw

def extRefs_A20240023029_0 : List ExtParaRef := [⟨"§ 2", "A20240023029", "12", 0⟩]
def expectedExtFaults_A20240023029_0 : List ParaFault := []
theorem ext_verified_A20240023029_0 : checkExtParaRefsTo DkLaw.D.A20240023029.law extRefs_A20240023029_0 = expectedExtFaults_A20240023029_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260095329", "9 a", 2⟩, ⟨"§ 1, stk. 3", "A20260095329", "9 a", 16⟩, ⟨"§ 2", "A20260095329", "9 a", 2⟩, ⟨"§ 2", "A20260095329", "9 a", 15⟩, ⟨"§ 3, stk. 1", "A20260095329", "9 a", 2⟩, ⟨"§ 8", "A20260095329", "48 h", 1⟩, ⟨"§ 9", "A20260095329", "48 h", 2⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 a", 31⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := []
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20220096905

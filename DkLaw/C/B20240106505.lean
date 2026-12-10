import DkLaw.Basic
import DkLaw.D.A20240006329

namespace DkLaw.C.B20240106505
open DkLaw

def extRefs_A20240006329_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20240006329", "1", 2⟩, ⟨"§ 2", "A20240006329", "1", 7⟩, ⟨"§ 8, stk. 6", "A20240006329", "1 a", 0⟩, ⟨"§ 52, stk. 1", "A20240006329", "1 c", 3⟩, ⟨"§ 57, stk. 1", "A20240006329", "3", 7⟩, ⟨"§ 65, stk. 2", "A20240006329", "4 a", 0⟩, ⟨"§ 65, stk. 2", "A20240006329", "7", 0⟩, ⟨"§ 78, stk. 1", "A20240006329", "17", 1⟩, ⟨"§ 78, stk. 2", "A20240006329", "17", 2⟩, ⟨"Indledning (hjemmel)", "A20240006329", "3", 8⟩, ⟨"Indledning (hjemmel)", "A20240006329", "3 a", 0⟩, ⟨"Indledning (hjemmel)", "A20240006329", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20240006329", "16", 2⟩, ⟨"Indledning (hjemmel)", "A20240006329", "18", 0⟩]
def expectedExtFaults_A20240006329_0 : List ParaFault := []
theorem ext_verified_A20240006329_0 : checkExtParaRefsTo DkLaw.D.A20240006329.law extRefs_A20240006329_0 = expectedExtFaults_A20240006329_0 := by decide +kernel

end DkLaw.C.B20240106505

import DkLaw.Basic
import DkLaw.D.A20220120329
import DkLaw.D.B20260116505

namespace DkLaw.C.B20190065605
open DkLaw

def extRefs_A20220120329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20220120329", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "14", 0⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 1⟩, ⟨"Indledning (hjemmel)", "A20220120329", "15 a", 2⟩, ⟨"Indledning (hjemmel)", "A20220120329", "24", 2⟩]
def expectedExtFaults_A20220120329_0 : List ParaFault := []
theorem ext_verified_A20220120329_0 : checkExtParaRefsTo DkLaw.D.A20220120329.law extRefs_A20220120329_0 = expectedExtFaults_A20220120329_0 := by decide +kernel

def extRefs_B20260116505_0 : List ExtParaRef := [⟨"§ 20, stk. 2", "B20260116505", "4", 0⟩, ⟨"§ 20, stk. 2", "B20260116505", "5", 0⟩]
def expectedExtFaults_B20260116505_0 : List ParaFault := []
theorem ext_verified_B20260116505_0 : checkExtParaRefsTo DkLaw.D.B20260116505.law extRefs_B20260116505_0 = expectedExtFaults_B20260116505_0 := by decide +kernel

end DkLaw.C.B20190065605

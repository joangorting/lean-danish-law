import DkLaw.Basic
import DkLaw.D.A20230105029
import DkLaw.D.B20250061505

namespace DkLaw.C.B20260119405
open DkLaw

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105029", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230105029", "6", 2⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

def extRefs_B20250061505_0 : List ExtParaRef := [⟨"§ 4, stk. 1", "B20250061505", "8", 0⟩]
def expectedExtFaults_B20250061505_0 : List ParaFault := []
theorem ext_verified_B20250061505_0 : checkExtParaRefsTo DkLaw.D.B20250061505.law extRefs_B20250061505_0 = expectedExtFaults_B20250061505_0 := by decide +kernel

end DkLaw.C.B20260119405

import DkLaw.Basic
import DkLaw.D.A20230105029
import DkLaw.D.B20260119405

namespace DkLaw.C.B20230064405
open DkLaw

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105029", "5 a", 2⟩, ⟨"Indledning (hjemmel)", "A20230105029", "5 a", 3⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

def extRefs_B20260119405_0 : List ExtParaRef := [⟨"§ 5", "B20260119405", "10", 2⟩, ⟨"§ 5", "B20260119405", "10", 4⟩]
def expectedExtFaults_B20260119405_0 : List ParaFault := []
theorem ext_verified_B20260119405_0 : checkExtParaRefsTo DkLaw.D.B20260119405.law extRefs_B20260119405_0 = expectedExtFaults_B20260119405_0 := by decide +kernel

end DkLaw.C.B20230064405

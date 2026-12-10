import DkLaw.Basic
import DkLaw.D.A20200090830
import DkLaw.D.A20240005329
import DkLaw.D.A20260028529

namespace DkLaw.C.B20250054605
open DkLaw

def extRefs_A20200090830_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20200090830", "12", 0⟩, ⟨"Indledning (hjemmel)", "A20200090830", "24", 4⟩]
def expectedExtFaults_A20200090830_0 : List ParaFault := []
theorem ext_verified_A20200090830_0 : checkExtParaRefsTo DkLaw.D.A20200090830.law extRefs_A20200090830_0 = expectedExtFaults_A20200090830_0 := by decide +kernel

def extRefs_A20240005329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20240005329", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20240005329", "45 a", 3⟩, ⟨"Indledning (hjemmel)", "A20240005329", "47", 1⟩, ⟨"Indledning (hjemmel)", "A20240005329", "47", 3⟩, ⟨"Indledning (hjemmel)", "A20240005329", "47 a", 0⟩]
def expectedExtFaults_A20240005329_0 : List ParaFault := []
theorem ext_verified_A20240005329_0 : checkExtParaRefsTo DkLaw.D.A20240005329.law extRefs_A20240005329_0 = expectedExtFaults_A20240005329_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 12, stk. 4", "A20260028529", "37 a", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20250054605

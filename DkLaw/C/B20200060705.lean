import DkLaw.Basic
import DkLaw.D.A20260044529
import DkLaw.D.B20190089705

namespace DkLaw.C.B20200060705
open DkLaw

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 4", "A20260044529", "149", 2⟩, ⟨"§ 4", "A20260044529", "147", 1⟩, ⟨"§ 5", "A20260044529", "74", 2⟩, ⟨"§ 5", "A20260044529", "74", 6⟩, ⟨"§ 6", "A20260044529", "154", 0⟩, ⟨"§ 7", "A20260044529", "104", 1⟩, ⟨"Indledning (hjemmel)", "A20260044529", "102", 5⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 5⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

def extRefs_B20190089705_0 : List ExtParaRef := [⟨"§ 5", "B20190089705", "6", 0⟩]
def expectedExtFaults_B20190089705_0 : List ParaFault := []
theorem ext_verified_B20190089705_0 : checkExtParaRefsTo DkLaw.D.B20190089705.law extRefs_B20190089705_0 = expectedExtFaults_B20190089705_0 := by decide +kernel

end DkLaw.C.B20200060705

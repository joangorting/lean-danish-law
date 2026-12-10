import DkLaw.Basic
import DkLaw.D.A20110045630
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20110063605
open DkLaw

def extRefs_A20110045630_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20110045630", "33", 9⟩, ⟨"Indledning (hjemmel)", "A20110045630", "47", 2⟩, ⟨"Indledning (hjemmel)", "A20110045630", "177", 7⟩, ⟨"Indledning (hjemmel)", "A20110045630", "221", 3⟩]
def expectedExtFaults_A20110045630_0 : List ParaFault := []
theorem ext_verified_A20110045630_0 : checkExtParaRefsTo DkLaw.D.A20110045630.law extRefs_A20110045630_0 = expectedExtFaults_A20110045630_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260043229", "104", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "102", 7⟩, ⟨"Indledning (hjemmel)", "A20260043229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20260044529", "46", 2⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20110063605

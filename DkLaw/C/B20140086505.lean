import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260044529

namespace DkLaw.C.B20140086505
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 2", "A20260043229", "5", 1⟩, ⟨"Indledning (hjemmel)", "A20260043229", "70", 7⟩, ⟨"Indledning (hjemmel)", "A20260043229", "71", 2⟩, ⟨"Indledning (hjemmel)", "A20260043229", "101", 5⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260044529_0 : List ExtParaRef := [⟨"§ 2", "A20260044529", "2", 0⟩, ⟨"§ 2", "A20260044529", "2", 1⟩, ⟨"§ 28, stk. 5", "A20260044529", "63", 1⟩, ⟨"§ 28, stk. 5", "A20260044529", "142", 4⟩, ⟨"Indledning (hjemmel)", "A20260044529", "50", 3⟩, ⟨"Indledning (hjemmel)", "A20260044529", "51", 6⟩, ⟨"Indledning (hjemmel)", "A20260044529", "52", 6⟩, ⟨"Indledning (hjemmel)", "A20260044529", "53", 6⟩, ⟨"Indledning (hjemmel)", "A20260044529", "54", 8⟩, ⟨"Indledning (hjemmel)", "A20260044529", "63", 4⟩, ⟨"Indledning (hjemmel)", "A20260044529", "190", 3⟩]
def expectedExtFaults_A20260044529_0 : List ParaFault := []
theorem ext_verified_A20260044529_0 : checkExtParaRefsTo DkLaw.D.A20260044529.law extRefs_A20260044529_0 = expectedExtFaults_A20260044529_0 := by decide +kernel

end DkLaw.C.B20140086505

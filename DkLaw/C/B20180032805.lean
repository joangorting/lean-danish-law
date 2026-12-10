import DkLaw.Basic
import DkLaw.D.A20260043229
import DkLaw.D.A20260095329

namespace DkLaw.C.B20180032805
open DkLaw

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1", "A20260043229", "1", 1⟩, ⟨"§ 1", "A20260043229", "5", 1⟩, ⟨"§ 1", "A20260043229", "7", 0⟩, ⟨"§ 1", "A20260043229", "30", 0⟩, ⟨"§ 1", "A20260043229", "31", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260095329_0 : List ExtParaRef := [⟨"§ 2", "A20260095329", "9 q", 1⟩, ⟨"§ 2", "A20260095329", "9 q", 2⟩, ⟨"§ 3, stk. 1", "A20260095329", "9 q", 6⟩, ⟨"§ 5", "A20260095329", "9 q", 2⟩, ⟨"§ 5", "A20260095329", "9 q", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 q", 1⟩, ⟨"§ 6, stk. 1", "A20260095329", "9 q", 2⟩, ⟨"§ 7, stk. 6", "A20260095329", "9 q", 6⟩, ⟨"§ 8", "A20260095329", "9 q", 6⟩, ⟨"Indledning (hjemmel)", "A20260095329", "9 q", 14⟩]
def expectedExtFaults_A20260095329_0 : List ParaFault := [⟨"Indledning (hjemmel)", "A20260095329 § 9 q, stk. 14", "stk_out_of_range"⟩]
theorem ext_verified_A20260095329_0 : checkExtParaRefsTo DkLaw.D.A20260095329.law extRefs_A20260095329_0 = expectedExtFaults_A20260095329_0 := by decide +kernel

end DkLaw.C.B20180032805

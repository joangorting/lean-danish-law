import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20260044229

namespace DkLaw.C.B20260056505
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20140043329", "32 a", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20260044229_0 : List ExtParaRef := [⟨"§ 7, stk. 2", "A20260044229", "75", 6⟩, ⟨"§ 8", "A20260044229", "81", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "2 a", 0⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 3⟩, ⟨"Indledning (hjemmel)", "A20260044229", "75", 4⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 c", 1⟩, ⟨"Indledning (hjemmel)", "A20260044229", "81 c", 2⟩, ⟨"Indledning (hjemmel)", "A20260044229", "84", 0⟩]
def expectedExtFaults_A20260044229_0 : List ParaFault := [⟨"§ 7, stk. 2", "A20260044229 § 75, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_A20260044229_0 : checkExtParaRefsTo DkLaw.D.A20260044229.law extRefs_A20260044229_0 = expectedExtFaults_A20260044229_0 := by decide +kernel

end DkLaw.C.B20260056505

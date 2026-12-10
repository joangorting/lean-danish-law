import DkLaw.Basic
import DkLaw.D.A20250154229
import DkLaw.D.A20260043229

namespace DkLaw.C.B20260053605
open DkLaw

def extRefs_A20250154229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250154229", "5", 2⟩, ⟨"Indledning (hjemmel)", "A20250154229", "14", 2⟩]
def expectedExtFaults_A20250154229_0 : List ParaFault := []
theorem ext_verified_A20250154229_0 : checkExtParaRefsTo DkLaw.D.A20250154229.law extRefs_A20250154229_0 = expectedExtFaults_A20250154229_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260043229", "5", 1⟩, ⟨"§ 2, stk. 1", "A20260043229", "71 a", 1⟩, ⟨"§ 2, stk. 1", "A20260043229", "71 b", 1⟩, ⟨"§ 2, stk. 2", "A20260043229", "308", 0⟩, ⟨"§ 2, stk. 2", "A20260043229", "310", 0⟩, ⟨"§ 4, stk. 1", "A20260043229", "71 a", 1⟩, ⟨"§ 4, stk. 4", "A20260043229", "71 b", 0⟩, ⟨"Indledning (hjemmel)", "A20260043229", "71 a", 4⟩, ⟨"Indledning (hjemmel)", "A20260043229", "71 b", 6⟩, ⟨"Indledning (hjemmel)", "A20260043229", "373", 4⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

end DkLaw.C.B20260053605

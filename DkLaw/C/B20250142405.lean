import DkLaw.Basic
import DkLaw.D.A20230040730
import DkLaw.D.A20230105129

namespace DkLaw.C.B20250142405
open DkLaw

def extRefs_A20230040730_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230040730", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20230040730", "2", 4⟩, ⟨"Indledning (hjemmel)", "A20230040730", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "4", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20230040730", "7", 2⟩]
def expectedExtFaults_A20230040730_0 : List ParaFault := []
theorem ext_verified_A20230040730_0 : checkExtParaRefsTo DkLaw.D.A20230040730.law extRefs_A20230040730_0 = expectedExtFaults_A20230040730_0 := by decide +kernel

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20230105129", "9", 4⟩, ⟨"§ 4, stk. 2", "A20230105129", "9", 5⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := [⟨"§ 4, stk. 2", "A20230105129 § 9, stk. 4", "stk_out_of_range"⟩, ⟨"§ 4, stk. 2", "A20230105129 § 9, stk. 5", "stk_out_of_range"⟩]
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

end DkLaw.C.B20250142405

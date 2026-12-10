import DkLaw.Basic
import DkLaw.D.A20230105129
import DkLaw.D.A20260028529

namespace DkLaw.C.B20230127005
open DkLaw

def extRefs_A20230105129_0 : List ExtParaRef := [⟨"§ 2, stk. 3", "A20230105129", "2", 5⟩, ⟨"§ 6, stk. 1", "A20230105129", "4", 1⟩, ⟨"§ 8, stk. 1", "A20230105129", "8", 1⟩, ⟨"§ 8, stk. 2", "A20230105129", "8", 1⟩, ⟨"§ 8, stk. 3", "A20230105129", "8", 1⟩, ⟨"§ 8, stk. 4", "A20230105129", "8", 0⟩, ⟨"§ 8, stk. 5", "A20230105129", "8", 0⟩, ⟨"§ 8, stk. 7", "A20230105129", "8", 0⟩, ⟨"§ 10, stk. 1", "A20230105129", "4", 0⟩, ⟨"§ 11, stk. 1", "A20230105129", "6", 2⟩, ⟨"§ 11, stk. 1", "A20230105129", "6", 3⟩, ⟨"§ 11, stk. 2", "A20230105129", "6", 2⟩, ⟨"§ 12, stk. 2", "A20230105129", "23", 0⟩, ⟨"§ 12, stk. 3", "A20230105129", "23", 2⟩, ⟨"§ 14, stk. 1", "A20230105129", "4", 1⟩, ⟨"§ 14, stk. 1", "A20230105129", "8", 0⟩, ⟨"§ 14, stk. 2", "A20230105129", "4", 4⟩, ⟨"§ 14, stk. 2", "A20230105129", "8", 0⟩, ⟨"§ 18, stk. 5", "A20230105129", "1", 0⟩, ⟨"§ 20", "A20230105129", "3", 2⟩, ⟨"§ 22", "A20230105129", "4", 1⟩, ⟨"§ 28, stk. 1", "A20230105129", "3", 0⟩, ⟨"Indledning (hjemmel)", "A20230105129", "2", 8⟩, ⟨"Indledning (hjemmel)", "A20230105129", "23", 5⟩]
def expectedExtFaults_A20230105129_0 : List ParaFault := []
theorem ext_verified_A20230105129_0 : checkExtParaRefsTo DkLaw.D.A20230105129.law extRefs_A20230105129_0 = expectedExtFaults_A20230105129_0 := by decide +kernel

def extRefs_A20260028529_0 : List ExtParaRef := [⟨"§ 13, stk. 3", "A20260028529", "20", 0⟩, ⟨"§ 15, stk. 4", "A20260028529", "21", 0⟩, ⟨"§ 15, stk. 4", "A20260028529", "23", 0⟩]
def expectedExtFaults_A20260028529_0 : List ParaFault := []
theorem ext_verified_A20260028529_0 : checkExtParaRefsTo DkLaw.D.A20260028529.law extRefs_A20260028529_0 = expectedExtFaults_A20260028529_0 := by decide +kernel

end DkLaw.C.B20230127005

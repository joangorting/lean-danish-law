import DkLaw.Basic
import DkLaw.D.A20250154129
import DkLaw.D.B20220080705

namespace DkLaw.C.B20240127805
open DkLaw

def extRefs_A20250154129_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20250154129", "2", 1⟩, ⟨"§ 1, stk. 2", "A20250154129", "2", 3⟩, ⟨"§ 2, stk. 3", "A20250154129", "11", 3⟩, ⟨"§ 13, stk. 3", "A20250154129", "11", 3⟩, ⟨"§ 13, stk. 5", "A20250154129", "2", 3⟩, ⟨"§ 17, stk. 2", "A20250154129", "8", 6⟩, ⟨"§ 17, stk. 2", "A20250154129", "8", 8⟩, ⟨"§ 27, stk. 2", "A20250154129", "8", 6⟩, ⟨"§ 27, stk. 2", "A20250154129", "8", 8⟩, ⟨"Indledning (hjemmel)", "A20250154129", "8", 7⟩, ⟨"Indledning (hjemmel)", "A20250154129", "39", 3⟩]
def expectedExtFaults_A20250154129_0 : List ParaFault := []
theorem ext_verified_A20250154129_0 : checkExtParaRefsTo DkLaw.D.A20250154129.law extRefs_A20250154129_0 = expectedExtFaults_A20250154129_0 := by decide +kernel

def extRefs_B20220080705_0 : List ExtParaRef := [⟨"§ 12, stk. 1", "B20220080705", "31", 5⟩, ⟨"§ 22, stk. 1", "B20220080705", "31", 5⟩]
def expectedExtFaults_B20220080705_0 : List ParaFault := []
theorem ext_verified_B20220080705_0 : checkExtParaRefsTo DkLaw.D.B20220080705.law extRefs_B20220080705_0 = expectedExtFaults_B20220080705_0 := by decide +kernel

end DkLaw.C.B20240127805

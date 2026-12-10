import DkLaw.Basic
import DkLaw.D.A20250068129
import DkLaw.D.B20230056705

namespace DkLaw.C.B20220119405
open DkLaw

def extRefs_A20250068129_0 : List ExtParaRef := [⟨"§ 20", "A20250068129", "18", 8⟩, ⟨"§ 21, stk. 1", "A20250068129", "18", 4⟩, ⟨"§ 21, stk. 1", "A20250068129", "18", 5⟩, ⟨"§ 21, stk. 2", "A20250068129", "14", 2⟩, ⟨"§ 23", "A20250068129", "18", 7⟩, ⟨"Indledning (hjemmel)", "A20250068129", "15", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "17", 1⟩, ⟨"Indledning (hjemmel)", "A20250068129", "18", 2⟩, ⟨"Indledning (hjemmel)", "A20250068129", "81", 3⟩]
def expectedExtFaults_A20250068129_0 : List ParaFault := []
theorem ext_verified_A20250068129_0 : checkExtParaRefsTo DkLaw.D.A20250068129.law extRefs_A20250068129_0 = expectedExtFaults_A20250068129_0 := by decide +kernel

def extRefs_B20230056705_0 : List ExtParaRef := [⟨"§ 5, stk. 4", "B20230056705", "6", 0⟩]
def expectedExtFaults_B20230056705_0 : List ParaFault := []
theorem ext_verified_B20230056705_0 : checkExtParaRefsTo DkLaw.D.B20230056705.law extRefs_B20230056705_0 = expectedExtFaults_B20230056705_0 := by decide +kernel

end DkLaw.C.B20220119405

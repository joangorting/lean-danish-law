import DkLaw.Basic
import DkLaw.D.A20240103129
import DkLaw.D.B20240099505

namespace DkLaw.C.B20230064805
open DkLaw

def extRefs_A20240103129_0 : List ExtParaRef := [⟨"§ 4", "A20240103129", "5", 1⟩, ⟨"§ 41, stk. 1", "A20240103129", "71", 0⟩, ⟨"§ 42, stk. 1", "A20240103129", "66", 0⟩, ⟨"§ 42, stk. 2", "A20240103129", "66", 3⟩, ⟨"Indledning (hjemmel)", "A20240103129", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "58 b", 1⟩, ⟨"Indledning (hjemmel)", "A20240103129", "60", 0⟩, ⟨"Indledning (hjemmel)", "A20240103129", "73", 1⟩]
def expectedExtFaults_A20240103129_0 : List ParaFault := []
theorem ext_verified_A20240103129_0 : checkExtParaRefsTo DkLaw.D.A20240103129.law extRefs_A20240103129_0 = expectedExtFaults_A20240103129_0 := by decide +kernel

def extRefs_B20240099505_0 : List ExtParaRef := [⟨"§ 7, stk. 4", "B20240099505", "6", 4⟩, ⟨"§ 9, stk. 2", "B20240099505", "8", 3⟩, ⟨"§ 16, stk. 3", "B20240099505", "15", 6⟩]
def expectedExtFaults_B20240099505_0 : List ParaFault := [⟨"§ 7, stk. 4", "B20240099505 § 6, stk. 4", "stk_out_of_range"⟩, ⟨"§ 16, stk. 3", "B20240099505 § 15, stk. 6", "stk_out_of_range"⟩]
theorem ext_verified_B20240099505_0 : checkExtParaRefsTo DkLaw.D.B20240099505.law extRefs_B20240099505_0 = expectedExtFaults_B20240099505_0 := by decide +kernel

end DkLaw.C.B20230064805

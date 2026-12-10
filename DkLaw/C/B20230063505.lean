import DkLaw.Basic
import DkLaw.D.A20260011829
import DkLaw.D.B20260116805

namespace DkLaw.C.B20230063505
open DkLaw

def extRefs_A20260011829_0 : List ExtParaRef := [⟨"§ 45, stk. 1", "A20260011829", "134 e", 1⟩, ⟨"§ 47, stk. 1", "A20260011829", "118", 1⟩, ⟨"§ 47, stk. 2", "A20260011829", "118", 1⟩]
def expectedExtFaults_A20260011829_0 : List ParaFault := []
theorem ext_verified_A20260011829_0 : checkExtParaRefsTo DkLaw.D.A20260011829.law extRefs_A20260011829_0 = expectedExtFaults_A20260011829_0 := by decide +kernel

def extRefs_B20260116805_0 : List ExtParaRef := [⟨"§ 13", "B20260116805", "28", 0⟩, ⟨"§ 13", "B20260116805", "30", 1⟩, ⟨"§ 13", "B20260116805", "34", 6⟩, ⟨"§ 13", "B20260116805", "31", 0⟩, ⟨"§ 13", "B20260116805", "29", 0⟩, ⟨"§ 13", "B20260116805", "32", 0⟩, ⟨"§ 18", "B20260116805", "28", 0⟩, ⟨"§ 18", "B20260116805", "29", 3⟩, ⟨"§ 18", "B20260116805", "32", 0⟩, ⟨"§ 24, stk. 3", "B20260116805", "1", 3⟩]
def expectedExtFaults_B20260116805_0 : List ParaFault := [⟨"§ 13", "B20260116805 § 34, stk. 6", "stk_out_of_range"⟩, ⟨"§ 18", "B20260116805 § 29, stk. 3", "stk_out_of_range"⟩]
theorem ext_verified_B20260116805_0 : checkExtParaRefsTo DkLaw.D.B20260116805.law extRefs_B20260116805_0 = expectedExtFaults_B20260116805_0 := by decide +kernel

end DkLaw.C.B20230063505

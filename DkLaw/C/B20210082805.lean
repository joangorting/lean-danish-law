import DkLaw.Basic
import DkLaw.D.A20250129829
import DkLaw.D.B20250090005

namespace DkLaw.C.B20210082805
open DkLaw

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "178", 0⟩, ⟨"§ 1", "A20250129829", "494", 2⟩, ⟨"§ 1", "A20250129829", "497", 2⟩, ⟨"§ 3", "A20250129829", "178", 4⟩, ⟨"§ 5, stk. 1", "A20250129829", "178", 5⟩, ⟨"§ 6, stk. 1", "A20250129829", "178", 6⟩, ⟨"§ 7", "A20250129829", "178", 7⟩, ⟨"§ 8, stk. 1", "A20250129829", "178", 8⟩, ⟨"§ 9", "A20250129829", "178", 9⟩, ⟨"Indledning (hjemmel)", "A20250129829", "178", 11⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_B20250090005_0 : List ExtParaRef := [⟨"§ 4", "B20250090005", "3", 0⟩, ⟨"§ 4", "B20250090005", "5", 0⟩, ⟨"§ 4", "B20250090005", "33", 0⟩, ⟨"§ 4", "B20250090005", "42", 0⟩, ⟨"§ 4", "B20250090005", "44", 0⟩, ⟨"§ 4", "B20250090005", "62", 0⟩, ⟨"§ 4", "B20250090005", "66", 1⟩, ⟨"§ 4", "B20250090005", "72", 2⟩, ⟨"§ 4", "B20250090005", "99", 0⟩, ⟨"§ 4", "B20250090005", "101", 0⟩, ⟨"§ 8, stk. 2", "B20250090005", "66", 2⟩, ⟨"§ 8, stk. 2", "B20250090005", "66", 3⟩, ⟨"§ 8, stk. 2", "B20250090005", "66", 4⟩]
def expectedExtFaults_B20250090005_0 : List ParaFault := []
theorem ext_verified_B20250090005_0 : checkExtParaRefsTo DkLaw.D.B20250090005.law extRefs_B20250090005_0 = expectedExtFaults_B20250090005_0 := by decide +kernel

end DkLaw.C.B20210082805

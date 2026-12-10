import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229
import DkLaw.D.B20240078705

namespace DkLaw.C.B20250090105
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1, stk. 5", "A20250129429", "68", 0⟩, ⟨"§ 1, stk. 5", "A20250129429", "69", 0⟩, ⟨"§ 6, stk. 2", "A20250129429", "114", 0⟩, ⟨"§ 6, stk. 2", "A20250129429", "114 j", 0⟩, ⟨"§ 11", "A20250129429", "38", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1, stk. 4", "A20250129829", "760", 4⟩, ⟨"§ 1, stk. 5", "A20250129829", "777", 0⟩, ⟨"§ 1, stk. 5", "A20250129829", "5", 0⟩, ⟨"Indledning (hjemmel)", "A20250129829", "776", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 4", "A20260098229", "78", 2⟩, ⟨"§ 5, stk. 1", "A20260098229", "23", 0⟩, ⟨"§ 6, stk. 1", "A20260098229", "23", 0⟩, ⟨"§ 6, stk. 2", "A20260098229", "23 a", 2⟩, ⟨"§ 7, stk. 1", "A20260098229", "24", 0⟩, ⟨"§ 7, stk. 1", "A20260098229", "29", 0⟩, ⟨"§ 14", "A20260098229", "66", 0⟩, ⟨"§ 15", "A20260098229", "21", 3⟩, ⟨"§ 15", "A20260098229", "22", 5⟩, ⟨"§ 15", "A20260098229", "25", 4⟩, ⟨"§ 15", "A20260098229", "26", 0⟩, ⟨"§ 15", "A20260098229", "27", 2⟩, ⟨"§ 15", "A20260098229", "28", 1⟩, ⟨"Indledning (hjemmel)", "A20260098229", "30", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "33", 6⟩, ⟨"Indledning (hjemmel)", "A20260098229", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "50", 0⟩, ⟨"Indledning (hjemmel)", "A20260098229", "78", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "80", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "89", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

def extRefs_B20240078705_0 : List ExtParaRef := [⟨"§ 10", "B20240078705", "10", 0⟩]
def expectedExtFaults_B20240078705_0 : List ParaFault := []
theorem ext_verified_B20240078705_0 : checkExtParaRefsTo DkLaw.D.B20240078705.law extRefs_B20240078705_0 = expectedExtFaults_B20240078705_0 := by decide +kernel

end DkLaw.C.B20250090105

import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220018005
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 1", "A20250129429", "68", 0⟩, ⟨"§ 1", "A20250129429", "69", 0⟩, ⟨"Indledning (hjemmel)", "A20250129429", "73 a", 2⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 1", "A20250129829", "765", 2⟩, ⟨"§ 1", "A20250129829", "777", 1⟩, ⟨"§ 1", "A20250129829", "809", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "765", 7⟩, ⟨"Indledning (hjemmel)", "A20250129829", "777", 2⟩, ⟨"Indledning (hjemmel)", "A20250129829", "811", 3⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260098229", "60", 1⟩, ⟨"§ 2, stk. 1", "A20260098229", "60", 4⟩, ⟨"§ 2, stk. 1", "A20260098229", "60", 5⟩, ⟨"§ 2, stk. 1", "A20260098229", "60", 6⟩, ⟨"§ 2, stk. 3", "A20260098229", "62", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "65", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "65 a", 1⟩, ⟨"§ 2, stk. 4", "A20260098229", "60", 11⟩, ⟨"§ 2, stk. 4", "A20260098229", "62", 5⟩, ⟨"§ 2, stk. 4", "A20260098229", "65", 4⟩, ⟨"§ 2, stk. 4", "A20260098229", "65 a", 4⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220018005

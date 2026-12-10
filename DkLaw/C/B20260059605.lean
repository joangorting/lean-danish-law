import DkLaw.Basic
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260079429

namespace DkLaw.C.B20260059605
open DkLaw

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 6, stk. 1", "A20250129429", "152", 0⟩, ⟨"§ 6, stk. 1", "A20250129429", "152 a", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 5", "A20250129829", "1018", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260079429_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260079429", "3", 1⟩, ⟨"§ 1, stk. 2", "A20260079429", "3", 1⟩, ⟨"§ 2, stk. 1", "A20260079429", "3", 1⟩, ⟨"Indledning (hjemmel)", "A20260079429", "60", 2⟩, ⟨"Indledning (hjemmel)", "A20260079429", "60", 4⟩, ⟨"Indledning (hjemmel)", "A20260079429", "60", 5⟩]
def expectedExtFaults_A20260079429_0 : List ParaFault := []
theorem ext_verified_A20260079429_0 : checkExtParaRefsTo DkLaw.D.A20260079429.law extRefs_A20260079429_0 = expectedExtFaults_A20260079429_0 := by decide +kernel

end DkLaw.C.B20260059605

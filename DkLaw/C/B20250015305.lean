import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20260066729

namespace DkLaw.C.B20250015305
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20140043329", "27", 0⟩, ⟨"§ 11, stk. 3", "A20140043329", "152", 0⟩, ⟨"§ 13, stk. 1", "A20140043329", "32 b", 0⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := [⟨"§ 11, stk. 3", "A20140043329 § 152", "missing_para"⟩]
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 11, stk. 3", "A20250129429", "152 c", 0⟩, ⟨"§ 11, stk. 3", "A20250129429", "152 f", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260066729_0 : List ExtParaRef := [⟨"§ 1", "A20260066729", "84 a", 0⟩, ⟨"§ 2", "A20260066729", "2", 0⟩, ⟨"§ 2", "A20260066729", "6", 0⟩, ⟨"§ 8, stk. 1", "A20260066729", "17", 0⟩, ⟨"§ 8, stk. 1", "A20260066729", "18 h", 0⟩, ⟨"§ 8, stk. 1", "A20260066729", "2", 0⟩, ⟨"§ 8, stk. 1", "A20260066729", "6", 0⟩, ⟨"§ 9, stk. 1", "A20260066729", "7", 1⟩, ⟨"§ 9, stk. 1", "A20260066729", "15", 0⟩, ⟨"§ 9, stk. 1", "A20260066729", "36", 0⟩, ⟨"§ 9, stk. 2", "A20260066729", "40", 1⟩, ⟨"§ 9, stk. 3", "A20260066729", "15", 0⟩, ⟨"§ 10, stk. 1", "A20260066729", "2", 0⟩, ⟨"§ 10, stk. 1", "A20260066729", "6", 0⟩, ⟨"§ 12, stk. 1", "A20260066729", "37", 2⟩, ⟨"§ 14, stk. 4", "A20260066729", "44", 3⟩, ⟨"§ 15, stk. 1", "A20260066729", "41", 0⟩, ⟨"§ 15, stk. 3", "A20260066729", "11", 0⟩, ⟨"§ 16, stk. 1", "A20260066729", "11", 0⟩, ⟨"§ 16, stk. 3", "A20260066729", "11", 0⟩, ⟨"§ 20, stk. 1", "A20260066729", "84 a", 0⟩, ⟨"§ 20, stk. 2", "A20260066729", "31", 0⟩, ⟨"§ 20, stk. 2", "A20260066729", "33", 0⟩, ⟨"Indledning (hjemmel)", "A20260066729", "84 a", 0⟩]
def expectedExtFaults_A20260066729_0 : List ParaFault := []
theorem ext_verified_A20260066729_0 : checkExtParaRefsTo DkLaw.D.A20260066729.law extRefs_A20260066729_0 = expectedExtFaults_A20260066729_0 := by decide +kernel

end DkLaw.C.B20250015305

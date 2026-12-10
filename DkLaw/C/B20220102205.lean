import DkLaw.Basic
import DkLaw.D.A20140043329
import DkLaw.D.A20250129429
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20220102205
open DkLaw

def extRefs_A20140043329_0 : List ExtParaRef := [⟨"§ 23", "A20140043329", "27", 6⟩]
def expectedExtFaults_A20140043329_0 : List ParaFault := []
theorem ext_verified_A20140043329_0 : checkExtParaRefsTo DkLaw.D.A20140043329.law extRefs_A20140043329_0 = expectedExtFaults_A20140043329_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 22", "A20250129429", "152", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 6, stk. 3", "A20250129829", "733", 0⟩, ⟨"§ 8, stk. 3", "A20250129829", "733", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "51", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "53", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "54", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "51 a", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "51", 2⟩, ⟨"§ 1, stk. 2", "A20260098229", "51", 3⟩, ⟨"§ 1, stk. 2", "A20260098229", "54", 0⟩, ⟨"§ 1, stk. 3", "A20260098229", "51", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "51", 3⟩, ⟨"§ 1, stk. 3", "A20260098229", "54", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "59 b", 0⟩, ⟨"§ 2, stk. 3", "A20260098229", "51 a", 1⟩, ⟨"§ 2, stk. 3", "A20260098229", "55 a", 1⟩, ⟨"§ 2, stk. 3", "A20260098229", "57 a", 1⟩, ⟨"§ 5, stk. 1", "A20260098229", "51", 4⟩, ⟨"§ 5, stk. 1", "A20260098229", "53", 1⟩, ⟨"§ 5, stk. 2", "A20260098229", "51", 4⟩, ⟨"§ 5, stk. 2", "A20260098229", "53", 1⟩, ⟨"§ 6, stk. 1", "A20260098229", "53", 1⟩, ⟨"§ 6, stk. 1", "A20260098229", "53", 2⟩, ⟨"§ 6, stk. 2", "A20260098229", "53", 1⟩, ⟨"§ 6, stk. 2", "A20260098229", "53", 2⟩, ⟨"§ 6, stk. 3", "A20260098229", "53", 3⟩, ⟨"§ 6, stk. 3", "A20260098229", "51", 0⟩, ⟨"§ 8, stk. 4", "A20260098229", "73", 2⟩, ⟨"§ 16, stk. 1", "A20260098229", "54", 1⟩, ⟨"§ 17, stk. 1", "A20260098229", "54", 2⟩, ⟨"§ 26, stk. 1", "A20260098229", "51", 2⟩, ⟨"§ 26, stk. 1", "A20260098229", "51", 4⟩, ⟨"§ 26, stk. 1", "A20260098229", "54", 1⟩, ⟨"§ 26, stk. 1", "A20260098229", "54", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "51", 5⟩, ⟨"Indledning (hjemmel)", "A20260098229", "53", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "54", 3⟩, ⟨"Indledning (hjemmel)", "A20260098229", "73", 4⟩, ⟨"Indledning (hjemmel)", "A20260098229", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20260098229", "111", 3⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20220102205

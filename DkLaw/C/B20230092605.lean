import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250129429
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230092605
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "26", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "27", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250129429_0 : List ExtParaRef := [⟨"§ 3, stk. 2", "A20250129429", "210", 0⟩, ⟨"§ 3, stk. 2", "A20250129429", "216", 0⟩, ⟨"§ 3, stk. 2", "A20250129429", "236", 0⟩]
def expectedExtFaults_A20250129429_0 : List ParaFault := []
theorem ext_verified_A20250129429_0 : checkExtParaRefsTo DkLaw.D.A20250129429.law extRefs_A20250129429_0 = expectedExtFaults_A20250129429_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "21", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "23", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "23", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "21", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "21", 2⟩, ⟨"§ 2, stk. 1", "A20260098229", "24", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "24", 0⟩, ⟨"§ 3, stk. 1", "A20260098229", "28", 0⟩, ⟨"§ 3, stk. 2", "A20260098229", "21", 2⟩, ⟨"§ 3, stk. 2", "A20260098229", "28", 0⟩, ⟨"§ 4, stk. 1", "A20260098229", "25", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "25", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "25", 1⟩, ⟨"§ 4, stk. 2", "A20260098229", "21", 2⟩, ⟨"§ 4, stk. 2", "A20260098229", "24", 0⟩, ⟨"§ 4, stk. 2", "A20260098229", "25", 2⟩, ⟨"§ 5", "A20260098229", "21", 2⟩, ⟨"§ 5", "A20260098229", "24", 0⟩, ⟨"§ 5", "A20260098229", "112", 0⟩, ⟨"§ 6", "A20260098229", "21", 2⟩, ⟨"§ 6", "A20260098229", "24", 0⟩, ⟨"§ 7, stk. 1", "A20260098229", "21", 2⟩, ⟨"§ 7, stk. 1", "A20260098229", "24", 0⟩, ⟨"§ 8, stk. 2", "A20260098229", "21", 2⟩, ⟨"§ 8, stk. 2", "A20260098229", "24", 0⟩, ⟨"§ 8, stk. 2", "A20260098229", "112", 0⟩, ⟨"§ 9, stk. 1", "A20260098229", "21", 2⟩, ⟨"§ 9, stk. 1", "A20260098229", "24", 0⟩, ⟨"§ 9, stk. 1", "A20260098229", "25", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230092605

import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230088405
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "33", 5⟩, ⟨"Indledning (hjemmel)", "A20230071930", "33 a", 6⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "33", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "33 a", 0⟩, ⟨"§ 3, stk. 1", "A20260098229", "33 a", 1⟩, ⟨"§ 3, stk. 2", "A20260098229", "33 a", 1⟩, ⟨"§ 3, stk. 2", "A20260098229", "33 a", 4⟩, ⟨"§ 3, stk. 3", "A20260098229", "33 a", 4⟩, ⟨"§ 3, stk. 4", "A20260098229", "33 a", 1⟩, ⟨"§ 3, stk. 4", "A20260098229", "33 a", 5⟩, ⟨"§ 12, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 14, stk. 3", "A20260098229", "63", 0⟩, ⟨"§ 15", "A20260098229", "43", 3⟩, ⟨"§ 17, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 17, stk. 1", "A20260098229", "33", 1⟩, ⟨"§ 17, stk. 2", "A20260098229", "33 a", 1⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230088405

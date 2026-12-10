import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230094005
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "63", 9⟩, ⟨"Indledning (hjemmel)", "A20230071930", "64", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 1, stk. 1", "A20260098229", "64", 0⟩, ⟨"§ 1, stk. 2", "A20260098229", "64", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 2, stk. 1", "A20260098229", "64", 0⟩, ⟨"§ 2, stk. 2", "A20260098229", "56", 1⟩, ⟨"§ 3", "A20260098229", "63", 1⟩, ⟨"§ 4, stk. 1", "A20260098229", "63", 3⟩, ⟨"§ 5, stk. 1", "A20260098229", "63", 0⟩, ⟨"§ 7", "A20260098229", "63", 8⟩, ⟨"§ 9, stk. 1", "A20260098229", "63", 7⟩, ⟨"§ 9, stk. 2", "A20260098229", "63", 7⟩, ⟨"§ 12, stk. 1", "A20260098229", "38", 0⟩, ⟨"§ 12, stk. 1", "A20260098229", "42", 0⟩, ⟨"§ 12, stk. 2", "A20260098229", "43", 3⟩, ⟨"§ 14, stk. 1", "A20260098229", "64", 1⟩, ⟨"§ 18, stk. 2", "A20260098229", "60", 0⟩, ⟨"§ 20, stk. 1", "A20260098229", "64", 1⟩, ⟨"§ 21, stk. 1", "A20260098229", "63", 1⟩, ⟨"§ 21, stk. 1", "A20260098229", "63", 2⟩, ⟨"§ 21, stk. 1", "A20260098229", "63", 3⟩, ⟨"§ 21, stk. 1", "A20260098229", "64", 1⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230094005

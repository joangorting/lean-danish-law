import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230088505
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "41", 0⟩, ⟨"Indledning (hjemmel)", "A20230071930", "42", 5⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "38", 1⟩, ⟨"§ 1, stk. 2", "A20260098229", "38", 2⟩, ⟨"§ 1, stk. 3", "A20260098229", "110", 1⟩, ⟨"§ 17", "A20260098229", "42", 3⟩, ⟨"§ 19", "A20260098229", "63", 1⟩, ⟨"§ 20, stk. 3", "A20260098229", "110", 1⟩, ⟨"§ 22, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 23, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 26, stk. 1", "A20260098229", "42", 4⟩, ⟨"§ 30", "A20260098229", "39", 0⟩, ⟨"§ 30", "A20260098229", "42", 0⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230088505

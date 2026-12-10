import DkLaw.Basic
import DkLaw.D.A20230071930
import DkLaw.D.A20250045729
import DkLaw.D.A20250129829
import DkLaw.D.A20260098229

namespace DkLaw.C.B20230093205
open DkLaw

def extRefs_A20230071930_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230071930", "59", 3⟩, ⟨"Indledning (hjemmel)", "A20230071930", "105", 2⟩, ⟨"Indledning (hjemmel)", "A20230071930", "111", 3⟩]
def expectedExtFaults_A20230071930_0 : List ParaFault := []
theorem ext_verified_A20230071930_0 : checkExtParaRefsTo DkLaw.D.A20230071930.law extRefs_A20230071930_0 = expectedExtFaults_A20230071930_0 := by decide +kernel

def extRefs_A20250045729_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20250045729", "809", 0⟩]
def expectedExtFaults_A20250045729_0 : List ParaFault := []
theorem ext_verified_A20250045729_0 : checkExtParaRefsTo DkLaw.D.A20250045729.law extRefs_A20250045729_0 = expectedExtFaults_A20250045729_0 := by decide +kernel

def extRefs_A20250129829_0 : List ExtParaRef := [⟨"§ 4, stk. 2", "A20250129829", "805", 0⟩]
def expectedExtFaults_A20250129829_0 : List ParaFault := []
theorem ext_verified_A20250129829_0 : checkExtParaRefsTo DkLaw.D.A20250129829.law extRefs_A20250129829_0 = expectedExtFaults_A20250129829_0 := by decide +kernel

def extRefs_A20260098229_0 : List ExtParaRef := [⟨"§ 1, stk. 1", "A20260098229", "59", 1⟩, ⟨"§ 1, stk. 1", "A20260098229", "59", 2⟩, ⟨"§ 3, stk. 1", "A20260098229", "59", 0⟩, ⟨"§ 4, stk. 1", "A20260098229", "59", 2⟩, ⟨"§ 5, stk. 1", "A20260098229", "59", 2⟩]
def expectedExtFaults_A20260098229_0 : List ParaFault := []
theorem ext_verified_A20260098229_0 : checkExtParaRefsTo DkLaw.D.A20260098229.law extRefs_A20260098229_0 = expectedExtFaults_A20260098229_0 := by decide +kernel

end DkLaw.C.B20230093205
